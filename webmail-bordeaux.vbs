' Webmail Bordeaux - Lance le webmail academique dans une fenetre dediee (mode application)
' Utilise Microsoft Edge en mode --app pour une experience type application native

Dim edgePath, mailURL, userDataDir, shell, fso, prefsPath, prefsFile, prefsContent

Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

edgePath = """C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"""
mailURL = "https://courrier.ac-bordeaux.fr"
userDataDir = shell.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\WebmailBordeauxApp"

' Creer le dossier du profil et le Default si necessaire
If Not fso.FolderExists(userDataDir) Then fso.CreateFolder(userDataDir)
If Not fso.FolderExists(userDataDir & "\Default") Then fso.CreateFolder(userDataDir & "\Default")

' Desactiver la traduction dans les preferences du profil
prefsPath = userDataDir & "\Default\Preferences"
If fso.FileExists(prefsPath) Then
    Set prefsFile = fso.OpenTextFile(prefsPath, 1)
    prefsContent = prefsFile.ReadAll
    prefsFile.Close
    If InStr(prefsContent, """translate""") = 0 Then
        prefsContent = Replace(prefsContent, "}", ",""translate"":{""enabled"":false}}", 1, 1)
        Set prefsFile = fso.OpenTextFile(prefsPath, 2)
        prefsFile.Write prefsContent
        prefsFile.Close
    End If
Else
    Set prefsFile = fso.CreateTextFile(prefsPath, True)
    prefsFile.Write "{""translate"":{""enabled"":false},""translate_blocked_languages"":[""en"",""fr""]}"
    prefsFile.Close
End If

' Lance Edge en mode application
shell.Run edgePath & " --app=" & mailURL & " --user-data-dir=""" & userDataDir & """ --start-maximized --disable-features=TranslateUI", 1, False

Set fso = Nothing
Set shell = Nothing
