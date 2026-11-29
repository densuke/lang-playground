// 単語を数える。コレクションの関数を並べるだけ
@main def words(): Unit =
  val text = "to be or not to be that is the question"
  val counts = text.split(" ").toList.groupBy(identity).map((w, ws) => (w, ws.size))
  counts.toList.sortBy((w, n) => (-n, w)).foreach((w, n) => println(s"$w: $n"))
