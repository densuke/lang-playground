class Counter
  var n: U32 = 0

actor Main
  new create(env: Env) =>
    let c: Counter val = recover val Counter end
    c.n = 1
