% Generated Code Do Not Modify

jclass('JcGameCanvasRunnable', 'JcGameRunnable', [], [f_logUtil = null, f_gameTickDisplayInfoSingleton = null, f_allBinaryGameCanvas = null, f_gameTickTimeDelayHelper = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameCanvasRunnable', s, jclinit, [],
    [nop,
        do(scall('JcGameRunnable', jclinit, []))]).

    
jmethod('JcGameCanvasRunnable', s, jnew, [l_allBinaryGameCanvas],
    [ret(alloc('JcGameCanvasRunnable', jinit_JcGameCanvasRunnable, [l_allBinaryGameCanvas], false))]).

jmethod('JcGameCanvasRunnable', i, jinit_JcGameCanvasRunnable, [l_allBinaryGameCanvas],
    [nop,
        do(nv(this, 'JcGameRunnable', jinit_JcGameRunnable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameTickDisplayInfoSingleton), scall('JcGameTickDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_allBinaryGameCanvas), l_allBinaryGameCanvas)]).

    
jmethod('JcGameCanvasRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(send(fld(this, f_allBinaryGameCanvas), jm_getLoopTimeHelperP, []), jm_setStartTime, [send(fld(this, f_gameTickTimeDelayHelper), jm_setStartTime, [])])),
            do(send(fld(this, f_gameTickDisplayInfoSingleton), jm_update, [])),
            do(send(fld(this, f_allBinaryGameCanvas), jm_processGame, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

    
jmethod('JcGameCanvasRunnable', i, jm_processLoopSleep, [],
    [nop,
        do(send(fld(this, f_allBinaryGameCanvas), jm_processLoopSleep, []))]).

