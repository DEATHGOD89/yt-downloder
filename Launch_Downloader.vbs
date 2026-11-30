Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
WshShell.CurrentDirectory = scriptDir

portableExe = scriptDir & "\YouTube_Downloader.exe"
distExe = scriptDir & "\dist\YouTube_Downloader\YouTube_Downloader.exe"

If fso.FileExists(portableExe) Then
    WshShell.Run """" & portableExe & """", 0, False
ElseIf fso.FileExists(distExe) Then
    WshShell.Run """" & distExe & """", 0, False
ElseIf fso.FileExists(scriptDir & "\app.py") Then
    localAppData = WshShell.ExpandEnvironmentStrings("%LOCALAPPDATA%")
    pyExe = localAppData & "\Programs\Python\Python313\pythonw.exe"
    If Not fso.FileExists(pyExe) Then
        pyExe = "pythonw.exe"
    End If
    WshShell.Run """" & pyExe & """ """ & scriptDir & "\app.py""", 0, False
End If
