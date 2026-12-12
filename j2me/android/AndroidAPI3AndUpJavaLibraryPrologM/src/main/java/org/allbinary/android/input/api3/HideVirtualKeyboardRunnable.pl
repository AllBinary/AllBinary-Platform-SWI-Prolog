% Generated Code Do Not Modify

jclass('JcHideVirtualKeyboardRunnable', 'JObject', ['JcRunnable'], [f_logUtil = null, f_activity = null], [], 'org.allbinary.android.input.api3', class).

jmethod('JcHideVirtualKeyboardRunnable', s, jclinit, [],
    [nop]).

    
jmethod('JcHideVirtualKeyboardRunnable', s, jnew, [l_activity],
    [ret(alloc('JcHideVirtualKeyboardRunnable', jinit_JcHideVirtualKeyboardRunnable, [l_activity], false))]).

jmethod('JcHideVirtualKeyboardRunnable', i, jinit_JcHideVirtualKeyboardRunnable, [l_activity],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_activity), l_activity)]).

    
jmethod('JcHideVirtualKeyboardRunnable', i, jm_run, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_inputMethodManager, send(fld(this, f_activity), jm_getSystemService, [sf('JcContext', 'INPUT_METHOD_SERVICE')])),
            local(l_viewCompositeInterface, fld(this, f_activity)),
            if(eq(l_viewCompositeInterface, null), [
                do(scall('JcForcedLogUtil', jm_log, ["Activity Null", this]))], []),
            local(l_view, send(l_viewCompositeInterface, jm_getView, [])),
            if(eq(send(l_view, jm_getWindowToken, []), null), [
                do(send(fld(this, f_logUtil), jm_putF, ["Unable to hide virtual keyboard as window token is null - This usually happens during loading when the view is not attached to a window", this, fld(l_commonStrings, f_RUN)])),
                ret], []),
            local(l_token, send(l_view, jm_getWindowToken, [])),
            do(send(l_inputMethodManager, jm_hideSoftInputFromWindow, [l_token, 0]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

