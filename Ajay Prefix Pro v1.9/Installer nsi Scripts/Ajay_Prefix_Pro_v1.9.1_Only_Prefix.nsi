; ---------------------------------------------------------
; Ajay Prefix Pro v1.9.1 Installer - License Button & Wine Check
; ---------------------------------------------------------

SetCompressor zlib

!include "MUI2.nsh"
!include "nsDialogs.nsh"
!include "LogicLib.nsh"
!include "WinMessages.nsh"

; --------------------------------
; General Settings
Name "Ajay Prefix Pro v1.9.1 (Only Prefix) Setup"
OutFile "Ajay_Prefix_Pro_v1.9.1_Only_Prefix.exe"

!define MUI_ICON "icon.ico"
RequestExecutionLevel admin
InstallDir "C:\" 

; --------------------------------
; Variables
Var Dialog
Var OptionRun
Var OptionLauncher
Var OptionWFM
Var OptionUpdate
Var OptionStatus
Var OptionInstallNew
Var OptionInstallOld
Var OptionAutoExit
Var BtnLicense
Var FontSubtitle
Var FontOptions

; Global state to hold Auto Exit preference after dialog is destroyed
Var AutoExitState

; File Existence Flags
Var HasRunFile
Var HasLauncherFile
Var HasWFMFile
Var HasUpdateFile
Var HasStatusFile

; Dynamic Control Positioning
Var CurrentY

; --------------------------------
; Modern UI Pages
Page custom OptionsPage OptionsPageLeave 
!insertmacro MUI_PAGE_INSTFILES 

!insertmacro MUI_LANGUAGE "English"

; --------------------------------
; Function: .onInit (Runs immediately on launch)
; --------------------------------
Function .onInit
  ClearErrors
  EnumRegKey $0 HKCU "Software\Wine" 0
  ${If} $0 == ""
    MessageBox MB_OK|MB_ICONSTOP "Wine Environment Not Detected!$\n$\nThis installer requires a Wine environment (HKCU\Software\Wine) to run. Installation cannot continue."
    Abort
  ${EndIf}
FunctionEnd

; --------------------------------
; Function to Open License File
; --------------------------------
Function OnClickLicense
    InitPluginsDir
    File /oname=$PLUGINSDIR\license.txt "license.txt"
    ExecShell "open" "$PLUGINSDIR\license.txt"
FunctionEnd

; --------------------------------
; Custom Menu Page
; --------------------------------
Function OptionsPage
  GetDlgItem $0 $HWNDPARENT 1034
  ShowWindow $0 0
  GetDlgItem $0 $HWNDPARENT 1037
  ShowWindow $0 0
  GetDlgItem $0 $HWNDPARENT 1038
  ShowWindow $0 0
  GetDlgItem $0 $HWNDPARENT 1039
  ShowWindow $0 0

  StrCpy $HasRunFile 0
  IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\AjayStartMenuPro.bat" 0 +2
    StrCpy $HasRunFile 1

  StrCpy $HasLauncherFile 0
  IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\ProLauncher.bat" 0 +2
    StrCpy $HasLauncherFile 1

  StrCpy $HasWFMFile 0
  IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\wfm2.bat" 0 +2
    StrCpy $HasWFMFile 1

  StrCpy $HasUpdateFile 0
  IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Start_Menu_Pro\Update Scripts Pro v1.9.lnk" 0 +2
    StrCpy $HasUpdateFile 1

  StrCpy $HasStatusFile 0
  IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\Check_Ajay_Prefix_Pro_Status.bat" 0 +2
    StrCpy $HasStatusFile 1

  GetDlgItem $0 $HWNDPARENT 2
  SendMessage $0 ${WM_SETTEXT} 0 "STR:Exit"
  GetDlgItem $0 $HWNDPARENT 1
  SendMessage $0 ${WM_SETTEXT} 0 "STR:Execute"
  SendMessage $HWNDPARENT ${WM_SETTEXT} 0 "STR:Ajay Prefix Pro v1.9.1 (Only Prefix) Setup"

  nsDialogs::Create 1018
  Pop $Dialog

  ${If} $Dialog == error
    Abort
  ${EndIf}

  ; Adjusted dialog height to fit the options neatly
  System::Call 'user32::SetWindowPos(i $Dialog, i 0, i 13, i 10, i 470, i 300, i 0x0014)'

  CreateFont $FontSubtitle "Segoe UI" 10 400
  CreateFont $FontOptions "Segoe UI" 10 400

  ${NSD_CreateLabel} 0 0 100% 25u "Choose your preferred action below and click Execute."
  Pop $0
  SendMessage $0 ${WM_SETFONT} $FontSubtitle 1

  ${NSD_CreateLabel} 0 25u 100% 1u ""
  Pop $0
  ${NSD_AddStyle} $0 ${SS_ETCHEDHORZ}

  IntOp $CurrentY 0 + 32

  ; --- Option 1: Run Viewer ---
  ${If} $HasRunFile == 1
    ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Run Ajay Start Menu Pro Viewer"
    Pop $OptionRun
    SendMessage $OptionRun ${WM_SETFONT} $FontOptions 1
    ${NSD_AddStyle} $OptionRun ${WS_GROUP}
    IntOp $CurrentY $CurrentY + 16
  ${EndIf}

  ; --- Option 2: Run Launcher ---
  ${If} $HasLauncherFile == 1
    ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Run Ajay Prefix Pro Launcher"
    Pop $OptionLauncher
    SendMessage $OptionLauncher ${WM_SETFONT} $FontOptions 1
    ${If} $HasRunFile == 0
      ${NSD_AddStyle} $OptionLauncher ${WS_GROUP}
    ${EndIf}
    IntOp $CurrentY $CurrentY + 16
  ${EndIf}

  ; --- Option 3: Run wfm2 ---
  ${If} $HasWFMFile == 1
    ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Run wfm2"
    Pop $OptionWFM
    SendMessage $OptionWFM ${WM_SETFONT} $FontOptions 1
    ${If} $HasRunFile == 0
      ${If} $HasLauncherFile == 0
        ${NSD_AddStyle} $OptionWFM ${WS_GROUP}
      ${EndIf}
    ${EndIf}
    IntOp $CurrentY $CurrentY + 16
  ${EndIf}

  ; --- Option 4: Update Scripts ---
  ${If} $HasUpdateFile == 1
    ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Update Scripts Pro v1.9"
    Pop $OptionUpdate
    SendMessage $OptionUpdate ${WM_SETFONT} $FontOptions 1
    ${If} $HasRunFile == 0
      ${If} $HasLauncherFile == 0
        ${If} $HasWFMFile == 0
          ${NSD_AddStyle} $OptionUpdate ${WS_GROUP}
        ${EndIf}
      ${EndIf}
    ${EndIf}
    IntOp $CurrentY $CurrentY + 16
  ${EndIf}

  ; --- Option 5: Check Status ---
  ${If} $HasStatusFile == 1
    ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Check Ajay Prefix Pro Status"
    Pop $OptionStatus
    SendMessage $OptionStatus ${WM_SETFONT} $FontOptions 1
    ${If} $HasRunFile == 0
      ${If} $HasLauncherFile == 0
        ${If} $HasWFMFile == 0
          ${If} $HasUpdateFile == 0
            ${NSD_AddStyle} $OptionStatus ${WS_GROUP}
          ${EndIf}
        ${EndIf}
      ${EndIf}
    ${EndIf}
    IntOp $CurrentY $CurrentY + 16
  ${EndIf}

  ; --- Option 6: Install Ajay Prefix Pro by Autoit Scripts (fast) ---
  ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Install Ajay Prefix Pro by Autoit Scripts (fast)"
  Pop $OptionInstallNew
  SendMessage $OptionInstallNew ${WM_SETFONT} $FontOptions 1
  ${If} $HasRunFile == 0
    ${If} $HasLauncherFile == 0
      ${If} $HasWFMFile == 0
        ${If} $HasUpdateFile == 0
          ${If} $HasStatusFile == 0
            ${NSD_AddStyle} $OptionInstallNew ${WS_GROUP}
          ${EndIf}
        ${EndIf}
      ${EndIf}
    ${EndIf}
  ${EndIf}
  IntOp $CurrentY $CurrentY + 16

  ; --- Option 7: Install Ajay Prefix Pro by Batch Script ---
  ${NSD_CreateRadioButton} 10u $CurrentYu 90% 14u "Install Ajay Prefix Pro by Batch Script"
  Pop $OptionInstallOld
  SendMessage $OptionInstallOld ${WM_SETFONT} $FontOptions 1
  IntOp $CurrentY $CurrentY + 24

  ; --- Bottom Controls ---
  ${NSD_CreateCheckBox} 10u $CurrentYu 60% 14u "Auto exit after 3 seconds"
  Pop $OptionAutoExit
  SendMessage $OptionAutoExit ${WM_SETFONT} $FontOptions 1
  ${NSD_Check} $OptionAutoExit

  IntOp $0 $CurrentY - 2
  ${NSD_CreateButton} 70% $0u 28% 16u "View License"
  Pop $BtnLicense
  ${NSD_OnClick} $BtnLicense OnClickLicense

  nsDialogs::Show
FunctionEnd

Function OptionsPageLeave
  ${NSD_GetState} $OptionAutoExit $AutoExitState 

  ${If} $HasRunFile == 1
    ${NSD_GetState} $OptionRun $0
    ${If} $0 == ${BST_CHECKED}
      IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\AjayStartMenuPro.bat" 0 +7
        ExecShell "open" "C:\AJAY_PREFIX_PRO\Ajay_Scripts\AjayStartMenuPro.bat"
        ${If} $AutoExitState == ${BST_CHECKED}
          Sleep 3000
          Quit
        ${EndIf}
        Abort 
      MessageBox MB_OK|MB_ICONEXCLAMATION "Viewer not found!"
      Abort
    ${EndIf}
  ${EndIf}

  ${If} $HasLauncherFile == 1
    ${NSD_GetState} $OptionLauncher $0
    ${If} $0 == ${BST_CHECKED}
      IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\ProLauncher.bat" 0 +7
        ExecShell "open" "C:\AJAY_PREFIX_PRO\Ajay_Scripts\ProLauncher.bat"
        ${If} $AutoExitState == ${BST_CHECKED}
          Sleep 3000
          Quit
        ${EndIf}
        Abort 
      MessageBox MB_OK|MB_ICONEXCLAMATION "Launcher not found!"
      Abort 
    ${EndIf}
  ${EndIf}

  ${If} $HasWFMFile == 1
    ${NSD_GetState} $OptionWFM $0
    ${If} $0 == ${BST_CHECKED}
      IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Scripts\wfm2.bat" 0 +7
        ExecShell "open" "C:\AJAY_PREFIX_PRO\Ajay_Scripts\wfm2.bat"
        ${If} $AutoExitState == ${BST_CHECKED}
          Sleep 3000
          Quit
        ${EndIf}
        Abort 
      MessageBox MB_OK|MB_ICONEXCLAMATION "wfm2.bat not found!"
      Abort
    ${EndIf}
  ${EndIf}

  ${If} $HasUpdateFile == 1
    ${NSD_GetState} $OptionUpdate $0
    ${If} $0 == ${BST_CHECKED}
      IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Start_Menu_Pro\Update Scripts Pro v1.9.lnk" 0 +7
        Exec 'cmd.exe /c start "" "C:\AJAY_PREFIX_PRO\Ajay_Start_Menu_Pro\Update Scripts Pro v1.9.lnk"'
        ${If} $AutoExitState == ${BST_CHECKED}
          Sleep 3000
          Quit
        ${EndIf}
        Abort
      MessageBox MB_OK|MB_ICONEXCLAMATION "Update Scripts Pro v1.9.lnk not found!"
      Abort
    ${EndIf}
  ${EndIf}

  ${If} $HasStatusFile == 1
    ${NSD_GetState} $OptionStatus $0
    ${If} $0 == ${BST_CHECKED}
      IfFileExists "C:\AJAY_PREFIX_PRO\Ajay_Start_Menu_Pro\Check Ajay Prefix Pro Status.lnk" 0 +7
        Exec 'cmd.exe /c start "" "C:\AJAY_PREFIX_PRO\Ajay_Start_Menu_Pro\Check Ajay Prefix Pro Status.lnk"'
        ${If} $AutoExitState == ${BST_CHECKED}
          Sleep 3000
          Quit
        ${EndIf}
        Abort
      MessageBox MB_OK|MB_ICONEXCLAMATION "Check_Ajay_Prefix_Pro_Status.bat not found!"
      Abort
    ${EndIf}
  ${EndIf}

  ; Handle Option: Install Ajay Prefix Pro by Batch Script (Run1.ajau3)
  ${NSD_GetState} $OptionInstallOld $0
  ${If} $0 == ${BST_CHECKED}
    MessageBox MB_YESNO|MB_ICONQUESTION "By clicking Yes, you agree to the terms in license.txt. Proceed with batch script installation?" IDYES +2
    Abort
    WriteRegStr HKCU "Software\AjayPrefixPro" "SetupType" "Old"
    Return
  ${EndIf}

  ; Handle Option: Install Ajay Prefix Pro by Autoit Scripts (fast) (Install_Setup.ajau3)
  ${NSD_GetState} $OptionInstallNew $0
  ${If} $0 == ${BST_CHECKED}
    MessageBox MB_YESNO|MB_ICONQUESTION "By clicking Yes, you agree to the terms in license.txt. Proceed with autoit installation?" IDYES +2
    Abort
    WriteRegStr HKCU "Software\AjayPrefixPro" "SetupType" "New"
    Return
  ${EndIf}

  Abort
FunctionEnd

; --------------------------------
; Main Execution
Section "Main"
  SetDetailsPrint both
  DetailPrint "Unpacking Ajay Prefix Pro..."
  SetOutPath "C:\"
  File /r "Setup\*.*"
  
  ReadRegStr $0 HKCU "Software\AjayPrefixPro" "SetupType"
  
  ${If} $0 == "Old"
    IfFileExists "C:\temp\AutoIt3_x64.exe" 0 +4
      IfFileExists "C:\temp\Run1.ajau3" 0 +3
        Exec '"C:\temp\AutoIt3_x64.exe" "C:\temp\Run1.ajau3"'
        Goto +2
      MessageBox MB_OK|MB_ICONEXCLAMATION "Run1.ajau3 not found!"
      Goto +2
    MessageBox MB_OK|MB_ICONEXCLAMATION "AutoIt launcher not found!"
  ${Else}
    IfFileExists "C:\temp\AutoIt3_x64.exe" 0 +4
      IfFileExists "C:\temp\Install_Setup.ajau3" 0 +3
        Exec '"C:\temp\AutoIt3_x64.exe" "C:\temp\Install_Setup.ajau3"'
        Goto +2
      MessageBox MB_OK|MB_ICONEXCLAMATION "Install_Setup.ajau3 not found!"
      Goto +2
    MessageBox MB_OK|MB_ICONEXCLAMATION "AutoIt launcher not found!"
  ${EndIf}

  ${If} $AutoExitState == ${BST_CHECKED}
    DetailPrint "Finishing... Closing in 3 seconds."
    Sleep 3000
    Quit
  ${Else}
    DetailPrint "Installation complete."
  ${EndIf}
    SectionEnd
    
