Unicode true
!include "MUI2.nsh"
!define APP "BMW MGU Offline Manager"
!define EXE "BMW_MGU_Offline_Manager.exe"
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\BMWMGUOfflineManager"
Name "${APP} 1.2.2"
OutFile "..\dist\BMW_MGU_Offline_Manager_1.2.2_Setup_x64.exe"
InstallDir "$LOCALAPPDATA\Programs\BMW MGU Offline Manager"
RequestExecutionLevel user
SetCompressor zlib
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "SimpChinese"
!insertmacro MUI_LANGUAGE "English"
Section
  SetOutPath "$INSTDIR"
  File /r "..\dist\BMW_MGU_Offline_Manager\*.*"
  CreateDirectory "$INSTDIR\USB"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$SMPROGRAMS\${APP}.lnk" "$INSTDIR\${EXE}"
  WriteRegStr HKCU "${KEY}" "DisplayName" "${APP}"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "1.2.2"
  WriteRegStr HKCU "${KEY}" "Publisher" "Kan Ning"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
  WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\${EXE}"
SectionEnd
Section "Uninstall"
  Delete "$SMPROGRAMS\${APP}.lnk"
  DeleteRegKey HKCU "${KEY}"
  Delete "$INSTDIR\${EXE}"
  Delete "$INSTDIR\LICENSE"
  Delete "$INSTDIR\THIRD_PARTY_NOTICES.md"
  RMDir /r "$INSTDIR\_internal"
  RMDir /r "$INSTDIR\source"
  Delete "$INSTDIR\Uninstall.exe"
  RMDir "$INSTDIR\USB"
  RMDir "$INSTDIR"
SectionEnd
