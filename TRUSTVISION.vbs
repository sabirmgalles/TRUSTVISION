' TRUSTVISION 3D - no terminal launcher. Created by Sabir MGALLES
Set sh = CreateObject("WScript.Shell")
Set fs = CreateObject("Scripting.FileSystemObject")
root = fs.GetParentFolderName(WScript.ScriptFullName)
sh.CurrentDirectory = root
ok = fs.FileExists(root & "\.venv\ready.txt")
If ok Then ok = (sh.Run("cmd /c .venv\Scripts\python.exe -c 1", 0, True) = 0)
If ok Then
  sh.Run """" & root & "\.venv\Scripts\pythonw.exe"" run.py", 0, False
Else
  sh.Run """" & root & "\LANCER.bat""", 1, False
End If
