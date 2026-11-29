// expr.scala から Mul の場合分けを消したもの。コンパイラが書き忘れを警告する
enum Expr:
  case Num(n: Int)
  case Add(l: Expr, r: Expr)
  case Mul(l: Expr, r: Expr)

import Expr.*

def eval(e: Expr): Int = e match
  case Num(n)    => n
  case Add(l, r) => eval(l) + eval(r)

@main def run(): Unit =
  println(eval(Add(Num(1), Num(2))))
