sealed interface Shape
data class Circle(val radius: Int) : Shape
data class Rect(val width: Int, val height: Int) : Shape

fun describe(shape: Shape): String = when (shape) {
    is Circle -> "円 半径 ${shape.radius}"
    is Rect -> "長方形 ${shape.width} x ${shape.height}"
}

fun main() {
    val shapes = listOf(Circle(3), Rect(4, 5))
    shapes.forEach { println(describe(it)) }
    println(Rect(4, 5).copy(height = 6))
}
