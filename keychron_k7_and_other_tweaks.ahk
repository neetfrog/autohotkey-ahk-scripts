#Requires AutoHotkey v2.0
#SingleInstance Force

SetWorkingDir(A_ScriptDir)
SendMode("Input")

; Disable CapsLock toggle and track physical hold state
SetCapsLockState("AlwaysOff")
CapsLockHeld := false

*CapsLock:: {
    global CapsLockHeld := true
}

*CapsLock up:: {
    global CapsLockHeld := false
}

; Backtick = Escape
SC029::Send("{Escape}")

; CapsLock navigation, function, and volume layer
#HotIf CapsLockHeld

SC029::SendText("``")

*j::Send("{Blind}{Left}")
*k::Send("{Blind}{Down}")
*l::Send("{Blind}{Right}")
*i::Send("{Blind}{Up}")

*Backspace::Send("{Blind}{Delete}")

*1::Send("{Blind}{F1}")
*2::Send("{Blind}{F2}")
*3::Send("{Blind}{F3}")
*4::Send("{Blind}{F4}")
*5::Send("{Blind}{F5}")
*6::Send("{Blind}{F6}")
*7::Send("{Blind}{F7}")
*8::Send("{Blind}{F8}")
*9::Send("{Blind}{F9}")
*0::Send("{Blind}{F10}")
*-::Send("{Blind}{F11}")
*=::Send("{Blind}{F12}")

*WheelDown::SendEvent("{Volume_Down}")
*WheelUp::SendEvent("{Volume_Up}")
*MButton::SendEvent("{Volume_Mute}")

#HotIf

;;;;;;;;;

; Alt + 4 = Alt + F4
!4::Send("!{F4}")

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

PgDn::Send("{NumpadSub}")
PgUp::Send("{NumpadAdd}")

#HotIf
