Imports System

Module Program
    WithEvents Btn As New Button

    Sub Btn_Click() Handles Btn.Click
        Console.WriteLine("Button clicked")
    End Sub

    Sub Main()
        Btn.Press()
    End Sub
End Module
