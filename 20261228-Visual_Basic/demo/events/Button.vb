Class Button
    Public Event Click()

    Public Sub Press()
        RaiseEvent Click()
    End Sub
End Class
