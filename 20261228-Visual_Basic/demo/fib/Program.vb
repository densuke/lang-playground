Imports System

Module Program
    Function Fib(n As Integer) As Integer
        If n < 2 Then Return n
        Return Fib(n - 1) + Fib(n - 2)
    End Function

    Sub Main()
        For i As Integer = 0 To 10
            Console.Write(Fib(i) & " ")
        Next
        Console.WriteLine()
    End Sub
End Module
