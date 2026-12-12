% Generated Code Do Not Modify

jclass('JcDismissTitleProgressBarRunnable', 'JcProgressRunnable', [], [f_logUtil = null, f_ZOOM_OUT_AND_IN = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcDismissTitleProgressBarRunnable', s, jclinit, [],
    [nop,
        do(scall('JcProgressRunnable', jclinit, []))]).

    
jmethod('JcDismissTitleProgressBarRunnable', s, jnew, [l_midletActivity, l_progressCanvas],
    [ret(alloc('JcDismissTitleProgressBarRunnable', jinit_JcDismissTitleProgressBarRunnable, [l_midletActivity, l_progressCanvas], false))]).

jmethod('JcDismissTitleProgressBarRunnable', i, jinit_JcDismissTitleProgressBarRunnable, [l_midletActivity, l_progressCanvas],
    [nop,
        do(nv(this, 'JcProgressRunnable', jinit_JcProgressRunnable, [l_midletActivity, l_progressCanvas])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_ZOOM_OUT_AND_IN), arr([fld(scall('JcTransistionTypes', jm_getInstance, []), f_ZOOM_OUT), fld(scall('JcTransistionTypes', jm_getInstance, []), f_ZOOM_IN)]))]).

    
jmethod('JcDismissTitleProgressBarRunnable', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_midletActivity), jm_onDismissProgress, [fld(this, f_ZOOM_OUT_AND_IN)]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

