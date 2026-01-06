Dim shell, scriptDir, psScript, arg

Set shell = CreateObject("WScript.Shell")

scriptDir = CreateObject("Scripting.FileSystemObject") _
    .GetParentFolderName(WScript.ScriptFullName)

psScript = scriptDir & "\ImageToBase64Clipboard.ps1"
arg = WScript.Arguments(0)

shell.Run _
    "powershell.exe -NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass " & _
    "-File """ & psScript & """ -Path """ & arg & """", _
    0, False
