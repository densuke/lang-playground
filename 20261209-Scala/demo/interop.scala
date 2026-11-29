// Java のライブラリをそのまま使う
import java.time.LocalDate

@main def interop(): Unit =
  val day = LocalDate.of(2026, 12, 9)
  println(s"$day は ${day.getDayOfWeek}")
