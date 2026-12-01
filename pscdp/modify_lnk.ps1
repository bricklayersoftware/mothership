$ShortcutPath = "Z:\ProgramData\uwrt\ungoogled-chromium_158.0.8127.88-1.1_windows_x64\ungoogled-chromium_158.0.8127.88-1.1_windows_x64\Google Chrome.lnk"

# Initialize the WScript.Shell COM object
$WScriptShell = New-Object -ComObject WScript.Shell
$Shortcut = $WScriptShell.CreateShortcut($ShortcutPath)

# Configure shortcut properties
$Shortcut.TargetPath = "Z:\ProgramData\uwrt\ungoogled-chromium_158.0.8127.88-1.1_windows_x64\ungoogled-chromium_158.0.8127.88-1.1_windows_x64\ungoogled.exe"
$Shortcut.Arguments = "--remote-debugging-address=0.0.0.0 --remote-allow-origins=* --user-data-dir=C:\ProgramData\uwrt\chrome-test --remote-debugging-port=9223"
#$Shortcut.WorkingDirectory = "C:\Windows\System32"
#$Shortcut.IconLocation = "C:\Windows\System32\notepad.exe, 0"
#$Shortcut.Description = "Opens my text file"

# Save the .lnk file and release the COM object
$Shortcut.Save()
[System.Runtime.Interopservices.Marshal]::ReleaseComObject($WScriptShell) | Out-Null
