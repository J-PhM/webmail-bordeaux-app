' Installation de Webmail Bordeaux - Cree un raccourci sur le Bureau

Dim shell, shortcutPath, targetPath, fso

Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

' Chemin du raccourci sur le bureau
shortcutPath = shell.SpecialFolders("Desktop") & "\Webmail Bordeaux.lnk"

' Chemin du script VBS
targetPath = fso.GetParentFolderName(WScript.ScriptFullName) & "\webmail-bordeaux.vbs"

' Creer le raccourci
Set shortcut = shell.CreateShortcut(shortcutPath)
shortcut.TargetPath = "wscript.exe"
shortcut.Arguments = """" & targetPath & """"
shortcut.WorkingDirectory = fso.GetParentFolderName(targetPath)
shortcut.Description = "Webmail Bordeaux - Courrier academique"
shortcut.IconLocation = fso.GetParentFolderName(WScript.ScriptFullName) & "\webmail-bordeaux.ico,0"
shortcut.Save

MsgBox "Webmail Bordeaux installe !" & vbCrLf & vbCrLf & "Un raccourci 'Webmail Bordeaux' a ete cree sur votre bureau." & vbCrLf & "Double-cliquez dessus pour lancer l'application.", vbInformation, "Installation terminee"

Set shortcut = Nothing
Set shell = Nothing
Set fso = Nothing
