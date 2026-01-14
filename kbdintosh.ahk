; This script works with PowerToys Keyboard Manager remapping:
; - Cmd  → Ctrl (physical Cmd  sends Ctrl)
; - Opt  → Win  (physical Opt  sends Win)
; - Ctrl → Alt  (physical Ctrl sends Alt)

; KEY GUIDE (AutoHotkey v2)
; ^ Ctrl:  For example, `Send "^c"`   sends Ctrl+C.
; # Win:   For example, `Send "#e"`   sends Win+E.
; ! Alt:   For example, `Send "!a"`   sends Alt+A.
; + Shift: For example, `Send "+abC"` sends the text "AbC".
;
; & Ampersand combines two keys into a custom hotkey. For example, `Ctrl & Tab` means holding Ctrl while pressing Tab.

; ===== SCRIPT INITIALIZATION =====

; #Warn                     ; Uncomment to enable warnings to assist with detecting common errors.
SendMode("Input")           ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir(A_ScriptDir)  ; Ensures a consistent starting directory.

; Uncomment for Key History
; #InstallKeybdHook
; KeyHistory

; ===== APPLICATION & WINDOW MANAGEMENT =====

; Cmd+Q: Close the active application
;   Physical: Cmd+Q → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Q → Script: sends Alt+F4
^q::Send("!{f4}")

; Cmd+Tab: Switch between applications (AltTab behavior)
;   Physical: Cmd+Tab → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Tab → Script: triggers AltTab
Ctrl & Tab::AltTab

; Opt+Tab: Switch between tabs in current application
;   Physical: Opt+Tab → PowerToys: Opt→Win → Actual input: Win+Tab → Script: sends Ctrl+Tab
#Tab::Send("^{Tab}")

; ===== CURSOR AND SELECTION MOVEMENT =====

; Cmd+Left Arrow: Move cursor to beginning of current line
;   Physical: Cmd+Left → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Left → Script: sends Home
^Left::
{
    Suspend(true)
    Send("{Home}")
    Suspend(false)
    return
}

; Cmd+Right Arrow: Move cursor to end of current line
;   Physical: Cmd+Right → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Right → Script: sends End
^Right::
{
    Suspend(true)
    Send("{End}")
    Suspend(false)
    return
}

; Cmd+Up Arrow: Move cursor to beginning of document
;   Physical: Cmd+Up → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Up → Script: sends Ctrl+Home
^Up::
{
    Suspend(true)
    Send("^{Home}")
    Suspend(false)
    return
}

; Cmd+Down Arrow: Move cursor to end of document
;   Physical: Cmd+Down → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Down → Script: sends Ctrl+End
^Down::
{
    Suspend(true)
    Send("^{End}")
    Suspend(false)
    return
}

; Cmd+Shift+Left Arrow: Select from cursor to beginning of line
;   Physical: Cmd+Shift+Left → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Shift+Left → Script: sends Shift+Home
+^Left::
{
    Suspend(true)
    Send("+{Home}")
    Suspend(false)
    return
}

; Cmd+Shift+Right Arrow: Select from cursor to end of line
;   Physical: Cmd+Shift+Right → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Shift+Right → Script: sends Shift+End
+^Right::
{
    Suspend(true)
    Send("+{End}")
    Suspend(false)
    return
}

; Cmd+Shift+Up Arrow: Select from cursor to beginning of document
;   Physical: Cmd+Shift+Up → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Shift+Up → Script: sends Ctrl+Shift+Home
+^Up::
{
    Suspend(true)
    Send("+^{Home}")
    Suspend(false)
    return
}

; Cmd+Shift+Down Arrow: Select from cursor to end of document
;   Physical: Cmd+Shift+Down → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Shift+Down → Script: sends Ctrl+Shift+End
+^Down::
{
    Suspend(true)
    Send("+^{End}")
    Suspend(false)
    return
}

; Opt+Left Arrow: Jump cursor to previous word
;   Physical: Opt+Left → PowerToys: Opt→Win → Actual input: Win+Left → Script: sends Ctrl+Left
#Left::
{
    Suspend(true)
    Send("^{Left}")
    Suspend(false)
    return
}

; Opt+Right Arrow: Jump cursor to next word
;   Physical: Opt+Right → PowerToys: Opt→Win → Actual input: Win+Right → Script: sends Ctrl+Right
#Right::
{
    Suspend(true)
    Send("^{Right}")
    Suspend(false)
    return
}

; Opt+Shift+Left Arrow: Select from cursor to previous word
;   Physical: Opt+Shift+Left → PowerToys: Opt→Win → Actual input: Win+Shift+Left → Script: sends Ctrl+Shift+Left
+#Left::
{
    Suspend(true)
    Send("+^{Left}")
    Suspend(false)
    return
}

; Opt+Shift+Right Arrow: Select from cursor to next word
;   Physical: Opt+Shift+Right → PowerToys: Opt→Win → Actual input: Win+Shift+Right → Script: sends Ctrl+Shift+Right
+#Right::
{
    Suspend(true)
    Send("+^{Right}")
    Suspend(false)
    return
}

; ===== RESTORE CTRL SHORTCUTS (Ctrl→Alt PowerToys remapping) =====
; Note: These mappings use the Ctrl→Alt remapping configured in PowerToys

; Ctrl+C: Break/Interrupt (used in terminals)
;   Physical: Ctrl+C → PowerToys: Ctrl→Alt → Actual input: Alt+C → Script: sends Ctrl+C
!c::Send("^c")

; Ctrl+D: EOF/End-of-File (used in terminals)
;   Physical: Ctrl+D → PowerToys: Ctrl→Alt → Actual input: Alt+D → Script: sends Ctrl+D
!d::Send("^d")

; ===== WHAT'S NOT INCLUDED =====
;
; Basic editing shortcuts (already work via PowerToys Cmd→Ctrl remapping):
;   - Cmd+C (Copy), Cmd+V (Paste), Cmd+X (Cut)
;   - Cmd+Z (Undo), Cmd+Shift+Z (Redo)
;   - Cmd+A (Select All), Cmd+S (Save), Cmd+F (Find)
;   These work automatically and don't need explicit AutoHotkey mappings.
;
; Cmd+, (Preferences/Settings)
;   - Application-specific, no universal Windows mapping. Each app handles settings differently.

; ===== OPTIONAL MAPPINGS =====

; Cmd+W: Close current window/tab
;   Physical: Cmd+W → PowerToys: Cmd→Ctrl → Actual input: Ctrl+W → Script: sends Ctrl+F4 (close tab/document)
;   Note: Ctrl+W already works in browsers. This mapping sends Ctrl+F4 for apps that need it.
;   Uncomment the line below to enable:
; ^w::Send("^{F4}")

; Cmd+M: Minimize the active window (like the yellow minimize button on macOS)
;   Physical: Cmd+M → PowerToys: Cmd→Ctrl → Actual input: Ctrl+M → Script: minimizes active window
;   Uncomment the line below to enable:
; ^m::WinMinimize("A")

; Cmd+H: Minimize the active window (macOS uses this to "hide" applications)
;   Physical: Cmd+H → PowerToys: Cmd→Ctrl → Actual input: Ctrl+H → Script: minimizes active window
;   Uncomment the line below to enable:
; ^h::WinMinimize("A")

; Cmd+Delete: Delete from cursor to beginning of line
;   Physical: Cmd+Delete → PowerToys: Cmd→Ctrl → Actual input: Ctrl+Delete → Script: selects to line start and deletes
;   Uncomment the lines below to enable:
; ^BS::
; {
;     Send("+{Home}")
;     Send("{Delete}")
;     return
; }

; Opt+Delete: Delete previous word (already works with Ctrl+Backspace in Windows)
;   Physical: Opt+Delete → PowerToys: Opt→Win → Actual input: Win+Backspace → Script: sends Ctrl+Backspace
;   Uncomment the line below to enable:
; #BS::Send("^{BS}")
