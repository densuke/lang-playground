// 式を表すデータ型 (enum) と、パターンマッチによる計算
enum Expr:
  case Num(n: Int)
  case Add(l: Expr, r: Expr)
  case Mul(l: Expr, r: Expr)

import Expr.*

def eval(e: Expr): Int = e match
  case Num(n)    => n
  case Add(l, r) => eval(l) + eval(r)
  case Mul(l, r) => eval(l) * eval(r)

@main def run(): Unit =
  val e = Mul(Add(Num(1), Num(2)), Num(4))
  println(s"$e = ${eval(e)}")
