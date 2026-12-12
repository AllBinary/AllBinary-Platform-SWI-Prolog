% Generated Code Do Not Modify

jclass('JcShowVirtualKeyboardRunnable', 'JObject', ['JcRunnable'], [f_logUtil = null, f_activity = null], [], 'org.allbinary.android.input.api3', class).

jmethod('JcShowVirtualKeyboardRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcShowVirtualKeyboardRunnable', s, jnew, [l_activity],
    [ret(alloc('JcShowVirtualKeyboardRunnable', jinit_JcShowVirtualKeyboardRunnable, [l_activity], false))]).

jmethod('JcShowVirtualKeyboardRunnable', i, jinit_JcShowVirtualKeyboardRunnable, [l_activity],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_activity), l_activity)]).

    
jmethod('JcShowVirtualKeyboardRunnable', i, jm_run, [],
    [nop,
        try([
            local(l_inputMethodManager, send(fld(this, f_activity), jm_getSystemService, [sf('JcContext', 'INPUT_METHOD_SERVICE')])),
            local(l_viewCompositeInterface, fld(this, f_activity)),
            if(eq(l_viewCompositeInterface, null), [
                do(scall('JcForcedLogUtil', jm_log, ["Activity Null", this]))], []),
            local(l_view, send(l_viewCompositeInterface, jm_getView, [])),
            do(send(l_inputMethodManager, jm_toggleSoftInputFromWindow, [send(l_view, jm_getWindowToken, []), sf('JcInputMethodManager', 'SHOW_FORCED'), 0]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

