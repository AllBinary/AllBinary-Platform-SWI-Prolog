% Generated Code Do Not Modify

jclass('JcTitleProgressBarSetProgressRunnable', 'JcProgressRunnable', [], [f_logUtil = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcTitleProgressBarSetProgressRunnable', s, jclinit, [],
    [nop,
        do(scall('JcProgressRunnable', jclinit, []))]).

    
jmethod('JcTitleProgressBarSetProgressRunnable', s, jnew, [l_midletActivity, l_progressCanvas],
    [ret(alloc('JcTitleProgressBarSetProgressRunnable', jinit_JcTitleProgressBarSetProgressRunnable, [l_midletActivity, l_progressCanvas], false))]).

jmethod('JcTitleProgressBarSetProgressRunnable', i, jinit_JcTitleProgressBarSetProgressRunnable, [l_midletActivity, l_progressCanvas],
    [nop,
        do(nv(this, 'JcProgressRunnable', jinit_JcProgressRunnable, [l_midletActivity, l_progressCanvas])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleProgressBarSetProgressRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_midletActivity), jm_onSetProgress, [conv(i, send(fld(this, f_progressCanvas), jm_getValue, [])), send(fld(this, f_progressCanvas), jm_getText, [])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

