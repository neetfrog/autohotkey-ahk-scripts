#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook

; Auto-elevate to administrator
if !A_IsAdmin {
    try Run("*RunAs `"" A_ScriptFullPath "`"")
    ExitApp()
}

SetWorkingDir(A_ScriptDir)
SendMode("Input")
SetKeyDelay(25, 40)

; Keep CapsLock permanently off
SetCapsLockState("AlwaysOff")

; CapsLock interception
*CapsLock::Return
*CapsLock up::Return

; Fast key send
SendFastKey(keyName) {
    SendEvent("{" keyName "}")
}

; Game-compatible key send
SendGameKey(keyName) {
    SendEvent("{" keyName " down}")
    Sleep(35)
    SendEvent("{" keyName " up}")
}

; Reliable volume controls
VolumeDown() {
    SendEvent("{Volume_Down}")
}

VolumeUp() {
    SendEvent("{Volume_Up}")
}

VolumeMute() {
    SendEvent("{Volume_Mute}")
}

; Backtick = Escape
SC029::SendEvent("{Escape}")

; CapsLock navigation and function layer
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

; Volume controls
*WheelDown::VolumeDown()
*WheelUp::VolumeUp()
*MButton::VolumeMute()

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
