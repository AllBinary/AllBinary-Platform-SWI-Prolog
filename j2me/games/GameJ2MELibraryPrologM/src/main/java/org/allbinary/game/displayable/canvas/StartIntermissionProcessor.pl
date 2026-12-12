% Generated Code Do Not Modify

jclass('JcStartIntermissionProcessor', 'JcProcessor', [], [f_logUtil = null, f_commonStrings = null, f_gameCanvas = null, f_WAIT = 0], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcStartIntermissionProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcStartIntermissionProcessor', s, jnew, [l_gameCanvas],
    [ret(alloc('JcStartIntermissionProcessor', jinit_JcStartIntermissionProcessor, [l_gameCanvas], false))]).

jmethod('JcStartIntermissionProcessor', i, jinit_JcStartIntermissionProcessor, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_WAIT), 5000),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcStartIntermissionProcessor', i, jm_process, [],
    [nop,
        if(send(send(send(fld(this, f_gameCanvas), jm_getStartIntermissionInterface, []), jm_getTimeDelayHelper, []), jm_isElapsedTNT, [fld(this, f_WAIT)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["Intermission End", this, fld(fld(this, f_commonStrings), f_PROCESS)])),
            do(send(send(fld(this, f_gameCanvas), jm_getStartIntermissionInterface, []), jm_setEnabled, [false]))], [])]).

