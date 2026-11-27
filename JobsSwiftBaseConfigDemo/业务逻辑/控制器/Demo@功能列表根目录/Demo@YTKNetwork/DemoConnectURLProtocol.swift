//
//  DemoConnectURLProtocol.swift
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月25日，星期三.
//

import Foundation
import Network

/// Runs the CONNECT example on YTKNetwork's normal request completion path.
final class DemoConnectURLProtocol: URLProtocol, @unchecked Sendable {

    static let host = "httpbin.org"
    static let pathPrefix = "/anything/jobs-ytk-demo/"
    static let statusHeader = "X-Jobs-Demo-Connect-Status"
    static let requestHeader = "X-Jobs-Demo-Connect-Transport"

    private let queue = DispatchQueue(label: "com.jobs.ytk.connect")
    private var load: DemoConnectLoad?

    override class func canInit(with request: URLRequest) -> Bool {
        guard request.value(forHTTPHeaderField: requestHeader) == "1",
              request.httpMethod == "GET", let url = request.url else { return false }
        return url.scheme == "https" && url.host == host &&
            (url.port == nil || url.port == 443) && url.user == nil && url.password == nil &&
            url.path.hasPrefix(pathPrefix)
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        queue.async { [weak self] in
            guard let self else { return }
            let load = DemoConnectLoad(request: request, queue: queue) { [weak self] result in
                self?.complete(result)
            }
            self.load = load
            load.start()
        }
    }

    override func stopLoading() {
        queue.async { [self] in
            load?.cancel()
            load = nil
        }
    }

    private func complete(_ result: Result<DemoConnectResponse, Error>) {
        load = nil
        switch result {
        case .success(let response):
            client?.urlProtocol(self, didReceive: response.http, cacheStoragePolicy: .notAllowed)
            client?.urlProtocol(self, didLoad: response.data)
            client?.urlProtocolDidFinishLoading(self)
        case .failure(let error):
            client?.urlProtocol(self, didFailWithError: error)
        }
    }
}

private struct DemoConnectResponse {
    let http: HTTPURLResponse
    let data: Data
}

private final class DemoConnectLoad {

    private let request: URLRequest
    private let queue: DispatchQueue
    private let completion: (Result<DemoConnectResponse, Error>) -> Void
    private var listener: NWListener?
    private var session: URLSession?
    private var tunnels: [UUID: DemoConnectTunnel] = [:]
    private var didEstablishTunnel = false
    private var finished = false
    private var timeout: DispatchWorkItem?

    init(request: URLRequest,
         queue: DispatchQueue,
         completion: @escaping (Result<DemoConnectResponse, Error>) -> Void) {
        self.request = request
        self.queue = queue
        self.completion = completion
    }

    func start() {
        let parameters = NWParameters.tcp
        parameters.requiredLocalEndpoint = .hostPort(host: "127.0.0.1", port: .any)
        do {
            let listener = try NWListener(using: parameters)
            self.listener = listener
            listener.newConnectionHandler = { [weak self] connection in
                guard let self, !finished, tunnels.count < 2 else {
                    connection.cancel()
                    return
                }
                accept(connection)
            }
            listener.stateUpdateHandler = { [weak self, weak listener] state in
                guard let self, !finished else { return }
                switch state {
                case .ready:
                    guard let port = listener?.port, port != .any else {
                        finish(.failure(URLError(.cannotConnectToHost)))
                        return
                    }
                    fetchThroughTunnel(port: port)
                case .failed(let error):
                    finish(.failure(error))
                default:
                    break
                }
            }
            let timeout = DispatchWorkItem { [weak self] in
                self?.finish(.failure(URLError(.timedOut)))
            }
            self.timeout = timeout
            queue.asyncAfter(deadline: .now() + 20, execute: timeout)
            listener.start(queue: queue)
        } catch {
            finish(.failure(error))
        }
    }

    private func accept(_ connection: NWConnection) {
        let id = UUID()
        let tunnel = DemoConnectTunnel(client: connection,
                                       queue: queue,
                                       onEstablished: { [weak self] in
                                           self?.didEstablishTunnel = true
                                       },
                                       onClose: { [weak self] in
                                           self?.tunnels.removeValue(forKey: id)
                                       })
        tunnels[id] = tunnel
        tunnel.start()
    }

    private func fetchThroughTunnel(port: NWEndpoint.Port) {
        guard session == nil else { return }
        guard let url = request.url else {
            finish(.failure(URLError(.badURL)))
            return
        }
        let configuration = URLSessionConfiguration.ephemeral
        configuration.protocolClasses = []
        if #available(iOS 17.0, macOS 14.0, *) {
            let endpoint = nw_endpoint_create_host("127.0.0.1", String(port.rawValue))
            let proxy = nw_proxy_config_create_http_connect(endpoint, nil)
            nw_proxy_config_set_failover_allowed(proxy, false)
            configuration.proxyConfigurations = [ProxyConfiguration(_nw: proxy)]
        } else {
            configuration.connectionProxyDictionary = [
                "HTTPEnable": 1,
                "HTTPProxy": "127.0.0.1",
                "HTTPPort": port.rawValue,
                "HTTPSEnable": 1,
                "HTTPSProxy": "127.0.0.1",
                "HTTPSPort": port.rawValue
            ]
        }
        configuration.timeoutIntervalForResource = 18
        let session = URLSession(configuration: configuration)
        self.session = session
        var publicRequest = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData,
                                       timeoutInterval: request.timeoutInterval)
        publicRequest.httpShouldHandleCookies = false
        session.dataTask(with: publicRequest) { [weak self] data, response, error in
            guard let self else { return }
            queue.async {
                self.completeFetch(data: data, response: response, error: error)
            }
        }.resume()
    }

    private func completeFetch(data: Data?, response: URLResponse?, error: Error?) {
        if let error {
            let transportError = NSError(domain: "JobsYTKConnect",
                                         code: (error as NSError).code,
                                         userInfo: [NSLocalizedDescriptionKey: "HTTPS transport: \(error.localizedDescription)",
                                                    NSUnderlyingErrorKey: error])
            finish(.failure(transportError))
            return
        }
        guard didEstablishTunnel,
              let response = response as? HTTPURLResponse,
              response.url?.host == DemoConnectURLProtocol.host,
              let url = request.url else {
            finish(.failure(URLError(.badServerResponse)))
            return
        }
        var headers = response.allHeaderFields.reduce(into: [String: String]()) { headers, field in
            headers[String(describing: field.key)] = String(describing: field.value)
        }
        headers[DemoConnectURLProtocol.statusHeader] = "200"
        guard let forwarded = HTTPURLResponse(url: url,
                                              statusCode: response.statusCode,
                                              httpVersion: nil,
                                              headerFields: headers) else {
            finish(.failure(URLError(.badServerResponse)))
            return
        }
        finish(.success(DemoConnectResponse(http: forwarded, data: data ?? Data())))
    }

    func cancel() {
        guard !finished else { return }
        finished = true
        timeout?.cancel()
        timeout = nil
        listener?.cancel()
        listener = nil
        session?.invalidateAndCancel()
        session = nil
        let activeTunnels = Array(tunnels.values)
        tunnels.removeAll()
        activeTunnels.forEach { $0.close() }
    }

    private func finish(_ result: Result<DemoConnectResponse, Error>) {
        guard !finished else { return }
        cancel()
        completion(result)
    }
}

private final class DemoConnectTunnel {

    private let client: NWConnection
    private let queue: DispatchQueue
    private let onEstablished: () -> Void
    private let onClose: () -> Void
    private var upstream: NWConnection?
    private var requestHeader = Data()
    private var closed = false
    private var established = false

    init(client: NWConnection,
         queue: DispatchQueue,
         onEstablished: @escaping () -> Void,
         onClose: @escaping () -> Void) {
        self.client = client
        self.queue = queue
        self.onEstablished = onEstablished
        self.onClose = onClose
    }

    func start() {
        client.start(queue: queue)
        readHeader()
    }

    private func readHeader() {
        client.receive(minimumIncompleteLength: 1, maximumLength: 4096) { [weak self] data, _, isComplete, error in
            guard let self, !closed else { return }
            if let data { requestHeader.append(data) }
            guard requestHeader.count <= 8192 else {
                reject("431 Request Header Fields Too Large")
                return
            }
            if let end = requestHeader.range(of: Data("\r\n\r\n".utf8)) {
                verifyRequestLine(headerEnd: end.upperBound)
            } else if isComplete || error != nil {
                close()
            } else {
                readHeader()
            }
        }
    }

    private func verifyRequestLine(headerEnd: Int) {
        guard headerEnd == requestHeader.count,
              let header = String(data: requestHeader, encoding: .ascii),
              let line = header.components(separatedBy: "\r\n").first else {
            reject("400 Bad Request")
            return
        }
        let fields = line.split(separator: " ")
        guard fields.count == 3, fields[0] == "CONNECT",
              fields[2] == "HTTP/1.1" || fields[2] == "HTTP/1.0" else {
            reject("400 Bad Request")
            return
        }
        guard fields[1].lowercased() == "\(DemoConnectURLProtocol.host):443" else {
            reject("403 Forbidden")
            return
        }
        connectUpstream()
    }

    private func connectUpstream() {
        let upstream = NWConnection(host: NWEndpoint.Host(DemoConnectURLProtocol.host), port: .https, using: .tcp)
        self.upstream = upstream
        upstream.stateUpdateHandler = { [weak self, weak upstream] state in
            guard let self, let upstream, !closed else { return }
            switch state {
            case .ready:
                upstream.stateUpdateHandler = nil
                acknowledge(upstream)
            case .failed:
                reject("502 Bad Gateway")
            default:
                break
            }
        }
        upstream.start(queue: queue)
    }

    private func acknowledge(_ upstream: NWConnection) {
        client.send(content: Data("HTTP/1.1 200 Connection Established\r\n\r\n".utf8),
                    completion: .contentProcessed { [weak self, weak upstream] error in
            guard let self, let upstream, !closed else { return }
            guard error == nil else {
                close()
                return
            }
            established = true
            onEstablished()
            relay(from: client, to: upstream)
            relay(from: upstream, to: client)
        })
    }

    private func relay(from source: NWConnection, to destination: NWConnection) {
        source.receive(minimumIncompleteLength: 1, maximumLength: 32_768) { [weak self] data, _, isComplete, error in
            guard let self, !closed, established else { return }
            guard error == nil else {
                close()
                return
            }
            guard let data, !data.isEmpty else {
                if isComplete { close() } else { relay(from: source, to: destination) }
                return
            }
            destination.send(content: data, completion: .contentProcessed { [weak self] error in
                guard let self, !closed else { return }
                if isComplete || error != nil {
                    close()
                } else {
                    relay(from: source, to: destination)
                }
            })
        }
    }

    private func reject(_ status: String) {
        upstream?.stateUpdateHandler = nil
        client.send(content: Data("HTTP/1.1 \(status)\r\nContent-Length: 0\r\nConnection: close\r\n\r\n".utf8),
                    completion: .contentProcessed { [weak self] _ in self?.close() })
    }

    func close() {
        guard !closed else { return }
        closed = true
        upstream?.cancel()
        upstream = nil
        client.cancel()
        onClose()
    }
}
