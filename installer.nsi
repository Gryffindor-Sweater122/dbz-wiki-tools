!define APP_NAME "DBZ Wiki Tools"
!define APP_VERSION "1.0"
!define APP_EXE "DBZWikiTools.exe"

OutFile "${APP_NAME}_Setup_${APP_VERSION}.exe"
InstallDir "$PROGRAMFILES\${APP_NAME}"
RequestExecutionLevel admin

Page directory
Page instfiles

Section "Install"
    SetOutPath "$INSTDIR"
    File "build\Release\${APP_EXE}"
    CreateShortcut "$DESKTOP\${APP_NAME}.lnk" "$INSTDIR\${APP_EXE}"
SectionEnd

Section "Uninstall"
    Delete "$INSTDIR\${APP_EXE}"
    Delete "$DESKTOP\${APP_NAME}.lnk"
    RMDir "$INSTDIR"
SectionEnd
