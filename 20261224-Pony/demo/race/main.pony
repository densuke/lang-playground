class Counter
  var n: U32 = 0

actor Worker
  be work(c: Counter ref, out: OutStream) =>
    c.n = c.n + 1
    out.print("n = " + c.n.string())

actor Main
  new create(env: Env) =>
    let c = Counter
    Worker.work(c, env.out)
