fun lengthOrZero(text: String?): Int = text?.length ?: 0

fun main() {
    val name: String? = null
    println(lengthOrZero("Kotlin"))
    println(lengthOrZero(name))
}
