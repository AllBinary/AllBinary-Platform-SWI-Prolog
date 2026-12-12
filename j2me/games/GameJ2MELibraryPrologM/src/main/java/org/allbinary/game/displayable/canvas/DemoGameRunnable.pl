% Generated Code Do Not Modify

jclass('JcDemoGameRunnable', 'JcGameRunnable', [], [f_logUtil = null, f_demoCanvas = null, f_gameTickTimeDelayHelper = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoGameRunnable', s, jclinit, [],
    [nop,
        do(scall('JcGameRunnable', jclinit, []))]).

    
jmethod('JcDemoGameRunnable', s, jnew, [l_demoCanvas],
    [ret(alloc('JcDemoGameRunnable', jinit_JcDemoGameRunnable, [l_demoCanvas], false))]).

jmethod('JcDemoGameRunnable', i, jinit_JcDemoGameRunnable, [l_demoCanvas],
    [nop,
        do(nv(this, 'JcGameRunnable', jinit_JcGameRunnable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_demoCanvas), l_demoCanvas)]).

    
jmethod('JcDemoGameRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(send(fld(this, f_demoCanvas), jm_getLoopTimeHelperP, []), jm_setStartTime, [send(fld(this, f_gameTickTimeDelayHelper), jm_setStartTime, [])])),
            do(send(fld(this, f_demoCanvas), jm_processGame, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

    
jmethod('JcDemoGameRunnable', i, jm_processLoopSleep, [],
    [nop,
        do(send(fld(this, f_demoCanvas), jm_processLoopSleep, []))]).

