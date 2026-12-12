% Generated Code Do Not Modify

jclass('JcShowTitleProgressBarRunnable', 'JcProgressRunnable', [], [f_logUtil = null, f_FADE_IN_HALF = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcShowTitleProgressBarRunnable', s, jclinit, [],
    [nop,
        do(scall('JcProgressRunnable', jclinit, []))]).

    
jmethod('JcShowTitleProgressBarRunnable', s, jnew, [l_midletActivity, l_progressCanvas],
    [ret(alloc('JcShowTitleProgressBarRunnable', jinit_JcShowTitleProgressBarRunnable, [l_midletActivity, l_progressCanvas], false))]).

jmethod('JcShowTitleProgressBarRunnable', i, jinit_JcShowTitleProgressBarRunnable, [l_midletActivity, l_progressCanvas],
    [nop,
        do(nv(this, 'JcProgressRunnable', jinit_JcProgressRunnable, [l_midletActivity, l_progressCanvas])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_FADE_IN_HALF), arr([fld(scall('JcTransistionTypes', jm_getInstance, []), f_FADE_IN_TO_HALF_ALPHA), fld(scall('JcTransistionTypes', jm_getInstance, []), f_FADE_IN_FROM_HALF_ALPHA)]))]).

    
jmethod('JcShowTitleProgressBarRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_midletActivity), jm_onShowProgress, [false, fld(this, f_FADE_IN_HALF)]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

