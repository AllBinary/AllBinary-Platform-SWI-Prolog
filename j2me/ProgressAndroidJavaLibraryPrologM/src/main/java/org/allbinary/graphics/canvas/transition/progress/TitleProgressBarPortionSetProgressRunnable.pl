% Generated Code Do Not Modify

jclass('JcTitleProgressBarPortionSetProgressRunnable', 'JcProgressRunnable', [], [f_logUtil = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcTitleProgressBarPortionSetProgressRunnable', s, jclinit, [],
    [nop,
        do(scall('JcProgressRunnable', jclinit, []))]).

    
jmethod('JcTitleProgressBarPortionSetProgressRunnable', s, jnew, [l_midletActivity, l_progressCanvas],
    [ret(alloc('JcTitleProgressBarPortionSetProgressRunnable', jinit_JcTitleProgressBarPortionSetProgressRunnable, [l_midletActivity, l_progressCanvas], false))]).

jmethod('JcTitleProgressBarPortionSetProgressRunnable', i, jinit_JcTitleProgressBarPortionSetProgressRunnable, [l_midletActivity, l_progressCanvas],
    [nop,
        do(nv(this, 'JcProgressRunnable', jinit_JcProgressRunnable, [l_midletActivity, l_progressCanvas])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleProgressBarPortionSetProgressRunnable', i, jm_run, [],
    [nop,
        try([
            local(l_progressCanvas, fld(this, f_progressCanvas)),
            do(send(fld(this, f_midletActivity), jm_onSetProgress, [conv(i, bin(d, add, send(fld(this, f_progressCanvas), jm_getValue, []), bin(d, div, send(fld(this, f_progressCanvas), jm_getMaxValue, []), conv(d, send(l_progressCanvas, jm_getPortion, []))))), send(fld(this, f_progressCanvas), jm_getText, [])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

