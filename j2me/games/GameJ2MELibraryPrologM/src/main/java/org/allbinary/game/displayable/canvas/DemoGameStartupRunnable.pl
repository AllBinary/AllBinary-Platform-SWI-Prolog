% Generated Code Do Not Modify

jclass('JcDemoGameStartupRunnable', 'JcABRunnable', [], [f_logUtil = null, f_demoCanvas = null], ['TYPE' = 0], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoGameStartupRunnable', s, jclinit, [],
    [nop,
        do(scall('JcABRunnable', jclinit, [])),
        set(sf('JcDemoGameStartupRunnable', 'TYPE'), 4)]).

    
jmethod('JcDemoGameStartupRunnable', s, jnew, [l_demoCanvas],
    [ret(alloc('JcDemoGameStartupRunnable', jinit_JcDemoGameStartupRunnable, [l_demoCanvas], false))]).

jmethod('JcDemoGameStartupRunnable', i, jinit_JcDemoGameStartupRunnable, [l_demoCanvas],
    [nop,
        do(nv(this, 'JcABRunnable', jinit_JcABRunnable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_demoCanvas), l_demoCanvas)]).

    
jmethod('JcDemoGameStartupRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(this, jm_setRunning, [true])),
            do(send(fld(this, f_demoCanvas), jm_stopGameDemo, [])),
            do(send(fld(this, f_demoCanvas), jm_create, [])),
            do(send(fld(this, f_demoCanvas), jm_start, [])),
            do(send(this, jm_setRunning, [false]))], [c(['JcException'], l_e, [
            do(send(this, jm_setRunning, [false])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

    
jmethod('JcDemoGameStartupRunnable', i, jm_getType, [],
    [nop,
        ret(sf('JcDemoGameStartupRunnable', 'TYPE'))]).

