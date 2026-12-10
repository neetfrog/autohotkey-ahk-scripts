#Requires AutoHotkey v2.0
#SingleInstance Force

; Auto-elevate to administrator so elevated games and apps accept input
if !A_IsAdmin {
    try Run("*RunAs `"" A_ScriptFullPath "`"")
    ExitApp()
}

SetWorkingDir(A_ScriptDir)
SendMode("Input")
SetKeyDelay(25, 40)

; Keep CapsLock toggle off and swallow press/release events
SetCapsLockState("AlwaysOff")
*CapsLock::Return
*CapsLock up::Return

; Fast key send for snappy desktop navigation and editing
SendFastKey(keyName) {
    SendEvent("{" keyName "}")
}

; Explicit press-and-hold helper for games that drop fast keystrokes
SendGameKey(keyName) {
    SendEvent("{" keyName " down}")
    Sleep(35)
    SendEvent("{" keyName " up}")
}

; Backtick = Escape
SC029::SendEvent("{Escape}")

; CapsLock navigation, function, and volume layer
#HotIf GetKeyState("CapsLock", "P")

SC029::SendEvent("{Text}``")

*j::SendFastKey("Left")
*k::SendFastKey("Down")
*l::SendFastKey("Right")
*i::SendFastKey("Up")

*Backspace::SendFastKey("Delete")

*1::SendGameKey("F1")
*2::SendGameKey("F2")
*3::SendGameKey("F3")
*4::SendGameKey("F4")
*5::SendGameKey("F5")
*6::SendGameKey("F6")
*7::SendGameKey("F7")
*8::SendGameKey("F8")
*9::SendGameKey("F9")
*0::SendGameKey("F10")
*-::SendGameKey("F11")
*=::SendGameKey("F12")

*WheelDown::SendEvent("{Volume_Down}")
*WheelUp::SendEvent("{Volume_Up}")
*MButton::SendEvent("{Volume_Mute}")

#HotIf

;;;;;;;;;

; Alt + 4 = Alt + F4
!4::SendEvent("!{F4}")

;;;;;;;;;

; Sleep / Hibernate
#h::DllCall("PowrProf\SetSuspendState", "int", 1, "int", 0, "int", 0)
#y::DllCall("PowrProf\SetSuspendState", "int", 0, "int", 1, "int", 0)

;;;;;;;;;

; Quick script reload with tray notification
#Esc::{
    TrayTip("Reloading keychron_k7_and_other_tweaks.ahk", "AutoHotkey", "Iconi Mute")
    Sleep(300)
    Reload()
}

;;;;;;;;;

; Lightroom shortcuts
#HotIf WinActive("ahk_exe Lightroom.exe")

PgDn::SendEvent("{NumpadSub}")
PgUp::SendEvent("{NumpadAdd}")

#HotIf
