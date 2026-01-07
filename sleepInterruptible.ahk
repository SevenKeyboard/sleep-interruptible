#Requires AutoHotkey v1.1.31+
;==============================================================
; sleepInterruptible — Sleeps for a duration but can be interrupted without blocking message processing
;
; GitHub: https://github.com/SevenKeyboard/sleep-interruptible
; Author: SevenKeyboard Ltd. (2026)
; License: The Unlicense
;==============================================================
class VersionManager_sleepInterruptible
{
    static _ := VersionManager_sleepInterruptible._init()
    _init()    {
        global
        SLEEPINTERRUPTIBLE_VERSION := "1.0.0"
    }
}
sleepInterruptible(delay)    {
    local sleeper
    switch (delay)
    {
        case -1:    sleep -1
        case 0:     sleep 0
        default:
            sleeper := new InterruptibleSleeper_E80EF0F9
            sleeper.sleep(delay)
            sleeper := ""
    }
}
class InterruptibleSleeper_E80EF0F9
{
    sleep(delay)    {
        local
        this._inProgress := true
        prevIC := A_IsCritical
        objbm := objBindMethod(this, "_stopSleep")
        setTimer % objbm, % -delay
        while (this._inProgress)    {
            critical Off
            sleep -1
        }
        setTimer % objbm, Delete
        objbm := ""
        critical % prevIC
    }
    _stopSleep()    {
        this._inProgress := false
    }
}