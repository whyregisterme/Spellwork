Scriptname SW_UI Hidden
{Every Magelight UI call Spellwork makes. Magelight is optional: when it is missing, too old or
 not ready, Available() is false, nothing below calls it, and SW_Main falls back to message boxes.
 Kept apart from SW_Main so that script never names Magelight at all.

 The page is Data/Magelight/Spellwork/views/study/index.html, created hidden at startup by that
 folder's manifest.json. Magelight keeps nothing in the save, so Setup() runs on every load.}

string Function ModId() Global
    return "Spellwork"
EndFunction

; The manifest's view name. Not "study": Papyrus strings are interned without regard to case, so a
; "Study" any other script or record used first is what reaches Magelight, whose FindView compares
; names case-sensitively, and the view is never found (measured 2026-10-30: FindView returned 0 for
; "study" while Magelight's log showed the view registered). A name nobody else uses can't collide.
string Function ViewName() Global
    return "sw_study"
EndFunction

; 1.3.0: the oldest host this was tested on.
bool Function Available() Global
    if SKSE.GetPluginVersion("Magelight") <= 0
        return false
    endif
    return Magelight.GetVersion() >= 10300 && Magelight.IsReady()
EndFunction

; The page's view id, or 0 when there is no usable page this session.
int Function Setup() Global
    if !Available()
        return 0
    endif
    if !Magelight.RegisterMod(ModId(), "Spellwork")
        Debug.Trace("[Spellwork] Magelight refused the mod: " + Magelight.GetLastError(ModId()))
        return 0
    endif
    int view = Magelight.FindView(ModId(), ViewName())
    if view == 0
        Debug.Trace("[Spellwork] Magelight has no " + ViewName() + " view; is the Magelight/Spellwork folder installed?")
        return 0
    endif
    Magelight.RegisterListener(view, "swChoice")
    return view
EndFunction

; Hands the page its content, shows it and takes the cursor with the game paused. False when the cursor
; is taken: the view is hidden again and the caller uses a message box instead.
bool Function Open(int aiView, string asFunction, string asJson) Global
    if Magelight.IsUIModeActive()
        Debug.Trace("[Spellwork] Magelight UI mode is held (view " + Magelight.GetUIModeView() + "): not opening")
        return false
    endif
    Magelight.Call(aiView, asFunction, asJson)
    Magelight.ShowView(aiView, true)
    if !Magelight.RequestUIMode(aiView, true)
        Debug.Trace("[Spellwork] Magelight UI mode refused: " + Magelight.GetLastError(ModId()))
        Magelight.ShowView(aiView, false)
        return false
    endif
    return true
EndFunction

Function Close(int aiView) Global
    Magelight.ReleaseUIMode(ModId())
    Magelight.ShowView(aiView, false)
EndFunction

; Hands the page more content while it is up (the card's ward and settings), without touching UI mode.
Function Send(int aiView, string asFunction, string asJson) Global
    Magelight.Call(aiView, asFunction, asJson)
EndFunction

; 1.11.0: the host's mod list (PageUp with no page open). Puts Spellwork's card in it, opening it through
; our own script (openEvent: the ModEvent Magelight_LauncherOpen), and listens on asListener for the
; card's answers. False on an older host: no card, and the powers stay the ways in (SW_Main gives them
; back). Magelight keeps the card until the game exits, so this runs on every load (SW_Main.SetupUI).
bool Function AddHub(int aiView, string asListener) Global
    if Magelight.GetVersion() < 11100
        return false
    endif
    Magelight.RegisterListener(aiView, asListener)
    if !Magelight.SetLauncherEntry(aiView, "Spellwork", "icon.png", false, true)
        Debug.Trace("[Spellwork] Magelight refused the mod list card: " + Magelight.GetLastError(ModId()))
        return false
    endif
    return true
EndFunction
