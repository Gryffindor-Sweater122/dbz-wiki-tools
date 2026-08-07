!include MUI2.nsh

Name "DBZ Wiki Tools Installer"
OutFile "DBZWikiToolsInstaller.exe"
InstallDir "$PROGRAMFILES\MyApp"

!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "license.txt"
!insertmacro MUI_PAGE_CUSTOMFUNCTION_PRE LaunchOAuthLogin
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

!insertmacro MUI_LANGUAGE "English"

Section "Install"
    SetOutPath "$INSTDIR"
    File "DBZWikiTools.exe"
SectionEnd

Function LaunchOAuthLogin
    ExecWait '"$INSTDIR\OAuthHelper.exe"'
FunctionEnd
