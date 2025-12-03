$vbsScript = @"
Set objShell = CreateObject("WScript.Shell")
Randomize

minDelay = 30000
maxDelay = 300000
maxTabsToRestore = 3

Do While True
    delay = Int((maxDelay - minDelay + 1) * Rnd + minDelay)
    WScript.Sleep delay

    tabsToRestore = Int((maxTabsToRestore) * Rnd + 1)

    For i = 1 To tabsToRestore
        On Error Resume Next
        objShell.SendKeys "^(+T)"
        WScript.Sleep 1000

        objShell.SendKeys "^(+T)"
        WScript.Sleep 1000
    Next
Loop
"@

$vbsPath = [System.IO.Path]::Combine([System.IO.Path]::GetTempPath(), "RestoreTabsHelper.vbs")
$vbsScript | Out-File -FilePath $vbsPath -Encoding ASCII

Start-Process "wscript.exe" -ArgumentList "/B", $vbsPath -WindowStyle Hidden