!include "MUI2.nsh"

; General settings
Name "DBZ Wiki Tools"
OutFile "DBZWikiTools-Setup.exe"
InstallDir "$PROGRAMFILES64\DBZ Wiki Tools"
RequestExecutionLevel admin

; Interface pages
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "..\LICENSE.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

; Uninstaller pages
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES

!insertmacro MUI_LANGUAGE "English"

; Installation section
Section "Install"
    SetOutPath "$INSTDIR"
    
    ; Copy all files from your build folder
    File /r "..\build\*.*"
    
    ; Create Start Menu shortcut
    CreateDirectory "$SMPROGRAMS\DBZ Wiki Tools"
    CreateShortcut "$SMPROGRAMS\DBZ Wiki Tools\DBZ Wiki Tools.lnk" "$INSTDIR\DBZWikiTools.exe"
    
    ; Write uninstaller and registry keys for Add/Remove Programs
    WriteUninstaller "$INSTDIR\Uninstall.exe"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MyApp" "DisplayName" "DBZ Wiki Tools"
    WriteRegStr HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\MyApp" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd

; Uninstallation section
Section "Uninstall"
    Delete "$SMPROGRAMS\DBZ Wiki Tools\DBZ Wiki Tools.lnk"
    RMDir "$SMPROGRAMS\My Application"
    RMDir /r "$INSTDIR"
    DeleteRegKey HKLM "Software\Microsoft\Windows\CurrentVersion\Uninstall\DBZWikiTools"
SectionEnd
