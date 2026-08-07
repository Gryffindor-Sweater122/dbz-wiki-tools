!include MUI2.nsh

Name "DBZ Wiki Tools Installer"
OutFile "DBZWikiToolsInstaller.exe"
InstallDir "$PROGRAMFILES\MyApp"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "LICENSE"
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

Section "Install"
    SetOutPath "$INSTDIR"
    File "DBZWikiTools.exe"
SectionEnd
