# Swift 工程回归

![Jobs出品，必属精品](https://picsum.photos/1500/400)

## 🔥 <span id="前言">前言</span>

> 当前总行数：6（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

## 一、回归入口

- [模拟器选择验证](./SimulatorRuntime/selection_regression.rb)用 Ruby 夹具检查目标 runtime、设备选取与 WebKit 探针调用边界。
- [Pod 单元构建验证](./JobsPodsUpgrade/validate_builds.rb)根据真实已安装的 Pods 工程编排 Xcode 构建，输出构建日志和回归结果。
- [核心回归](./JobsPodsUpgrade/Core/README.md)和[网络回归](./JobsPodsUpgrade/Network/README.md)按原有工具链执行独立用例。

实际运行参数、安装顺序和运行环境见[模拟器构建工作流](../../.github/workflows/build_simulator_app.yml)。
