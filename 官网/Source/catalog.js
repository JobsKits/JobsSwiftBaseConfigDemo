// Both the browser and the build recompute dependency costs from the same published graph.
export function catalog(records, graph) {
  const outgoing = new Map(graph.internal.map((name) => [name, []]))
  for (const [from, to] of graph.edges) outgoing.get(from).push(to)
  return records.map((record) => {
    const dependencies = outgoing.get(record.name)
    const breakdown = { ...record.breakdown }
    if (!record.external) breakdown['依赖成本'] = dependencies ? Math.max(0, 15 - dependencies.length) : 0
    const score = record.external ? null : Object.values(breakdown).reduce((sum, n) => sum + n, 0)
    return { ...record, dependencies: dependencies || [], score, breakdown }
  })
}
