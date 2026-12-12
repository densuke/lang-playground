class Counter
  var n: U32 = 0

actor Worker
  be work(c: Counter iso, out: OutStream) =>
    c.n = c.n + 1
    out.print("n = " + c.n.string())

actor Main
  new create(env: Env) =>
    let c = recover iso Counter end
    Worker.work(consume c, env.out)
    c.n = 99
