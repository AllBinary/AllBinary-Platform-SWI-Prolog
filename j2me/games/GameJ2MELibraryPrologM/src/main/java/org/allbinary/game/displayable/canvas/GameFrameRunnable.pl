% Generated Code Do Not Modify

jclass('JcGameFrameRunnable', 'JcGameRunnable', [], [f_logUtil = null, f_gameTickDisplayInfoSingleton = null, f_allBinaryGameCanvas = null, f_gameTickTimeDelayHelper = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameFrameRunnable', s, jclinit, [],
    [nop,
        do(scall('JcGameRunnable', jclinit, []))]).

    
jmethod('JcGameFrameRunnable', s, jnew, [l_allBinaryGameCanvas],
    [ret(alloc('JcGameFrameRunnable', jinit_JcGameFrameRunnable, [l_allBinaryGameCanvas], false))]).

jmethod('JcGameFrameRunnable', i, jinit_JcGameFrameRunnable, [l_allBinaryGameCanvas],
    [nop,
        do(nv(this, 'JcGameRunnable', jinit_JcGameRunnable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameTickDisplayInfoSingleton), scall('JcGameTickDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_allBinaryGameCanvas), l_allBinaryGameCanvas)]).

    
jmethod('JcGameFrameRunnable', i, jm_run, [],
    [nop,
        try([
            local(l_allBinaryGameCanvas, fld(this, f_allBinaryGameCanvas)),
            do(send(send(l_allBinaryGameCanvas, jm_getLoopTimeHelperP, []), jm_setStartTime, [send(fld(this, f_gameTickTimeDelayHelper), jm_setStartTime, [])])),
            do(send(fld(this, f_gameTickDisplayInfoSingleton), jm_update, [])),
            do(send(l_allBinaryGameCanvas, jm_processGame, [])),
            if(or(not(send(l_allBinaryGameCanvas, jm_isRunning, [])), send(l_allBinaryGameCanvas, jm_isPaused, [])), [
                do(send(l_allBinaryGameCanvas, jm_notifyDonePainting, []))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

