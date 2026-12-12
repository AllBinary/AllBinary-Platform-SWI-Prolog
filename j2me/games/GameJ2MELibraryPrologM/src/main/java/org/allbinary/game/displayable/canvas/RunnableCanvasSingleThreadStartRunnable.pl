% Generated Code Do Not Modify

jclass('JcRunnableCanvasSingleThreadStartRunnable', 'JcGameRunnable', [], [f_logUtil = null, f_runnableCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcRunnableCanvasSingleThreadStartRunnable', s, jclinit, [],
    [nop,
        do(scall('JcGameRunnable', jclinit, []))]).

    
jmethod('JcRunnableCanvasSingleThreadStartRunnable', s, jnew, [l_demoCanvas],
    [ret(alloc('JcRunnableCanvasSingleThreadStartRunnable', jinit_JcRunnableCanvasSingleThreadStartRunnable, [l_demoCanvas], false))]).

jmethod('JcRunnableCanvasSingleThreadStartRunnable', i, jinit_JcRunnableCanvasSingleThreadStartRunnable, [l_demoCanvas],
    [nop,
        do(nv(this, 'JcGameRunnable', jinit_JcGameRunnable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_runnableCanvas), l_demoCanvas)]).

    
jmethod('JcRunnableCanvasSingleThreadStartRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_runnableCanvas), jm_run, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

    
jmethod('JcRunnableCanvasSingleThreadStartRunnable', i, jm_processLoopSleep, [],
    [nop,
        do(send(fld(this, f_runnableCanvas), jm_processLoopSleep, []))]).

