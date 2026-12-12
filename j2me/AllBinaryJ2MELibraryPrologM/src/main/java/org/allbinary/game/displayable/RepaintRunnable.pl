% Generated Code Do Not Modify

jclass('JcRepaintRunnable', 'JcARunnable', [], [f_canvas = null], [], 'org.allbinary.game.displayable', class).

jmethod('JcRepaintRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, []))]).

    
jmethod('JcRepaintRunnable', s, jnew, [l_canvas],
    [ret(alloc('JcRepaintRunnable', jinit_JcRepaintRunnable, [l_canvas], false))]).

jmethod('JcRepaintRunnable', i, jinit_JcRepaintRunnable, [l_canvas],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, [])),
        set(fld(this, f_canvas), l_canvas)]).

    
jmethod('JcRepaintRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_canvas), jm_repaint, [])),
            do(send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_process, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

