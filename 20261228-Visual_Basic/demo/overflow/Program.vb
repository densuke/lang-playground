Imports System

Module Program
    Sub Main()
        Dim n As Integer = Integer.MaxValue
        Console.WriteLine(n)
        Try
            n += 1
        Catch ex As OverflowException
            Console.WriteLine("OverflowException")
        End Try
    End Sub
End Module
