
#Requires AutoHotkey v2.0
#SingleInstance Force

SetWorkingDir(A_ScriptDir)

; More compatible input mode for games
SendMode("Event")
SetKeyDelay(0, 30)

; Keep CapsLock toggle off and swallow press/release events
SetCapsLockState("AlwaysOff")
*CapsLock::Return
*CapsLock up::Return

; Backtick = Escape
SC029::SendEvent("{Escape}")

; CapsLock navigation, function, and volume layer
#HotIf GetKeyState("CapsLock", "P")

SC029::SendEvent("``")

; Arrow navigation
*j::SendEvent("{Left}")
*k::SendEvent("{Down}")
*l::SendEvent("{Right}")
*i::SendEvent("{Up}")

; Delete
*Backspace::SendEvent("{Delete}")

; Function keys
*1::SendEvent("{F1}")
*2::SendEvent("{F2}")
*3::SendEvent("{F3}")
*4::SendEvent("{F4}")
*5::SendEvent("{F5}")
*6::SendEvent("{F6}")
*7::SendEvent("{F7}")
*8::SendEvent("{F8}")
*9::SendEvent("{F9}")
*0::SendEvent("{F10}")
*-::SendEvent("{F11}")
*=::SendEvent("{F12}")

; Volume control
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

; Quick script reload
#Esc::Reload()

;;;;;;;;;

; Lightroom shortcuts
#HotIf WinActive("ahk_exe Lightroom.exe")

PgDn::SendEvent("{NumpadSub}")
PgUp::SendEvent("{NumpadAdd}")

#HotIf
