; Startup + youtube-music-windows:// protocol

!macro NSIS_HOOK_POSTINSTALL
  WriteRegStr HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "YouTube Music" '"$INSTDIR\YouTube Music.exe"'
  WriteRegStr HKCU "Software\Classes\youtube-music-windows" "" "URL:YouTube Music"
  WriteRegStr HKCU "Software\Classes\youtube-music-windows" "URL Protocol" ""
  WriteRegStr HKCU "Software\Classes\youtube-music-windows\shell\open\command" "" '"$INSTDIR\YouTube Music.exe" "%1"'
!macroend

!macro NSIS_HOOK_PREUNINSTALL
  DeleteRegValue HKCU "Software\Microsoft\Windows\CurrentVersion\Run" "YouTube Music"
  DeleteRegKey HKCU "Software\Classes\youtube-music-windows"
!macroend
