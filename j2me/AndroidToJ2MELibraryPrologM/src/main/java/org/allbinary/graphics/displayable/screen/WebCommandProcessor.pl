% Generated Code Do Not Modify

jclass('JcWebCommandProcessor', 'JObject', [], [f_logUtil = null, f_aboutCommandProcessor = null, f_WEB_VIEW_ACTIVITY = null, f_list = null], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcWebCommandProcessor', s, jclinit, [],
    [nop,
        set(sf('JcWebCommandProcessor', 'instance'), new('JcWebCommandProcessor', []))]).

jmethod('JcWebCommandProcessor', s, jnew, [],
    [ret(alloc('JcWebCommandProcessor', jinit_JcWebCommandProcessor, [], false))]).

jmethod('JcWebCommandProcessor', i, jinit_JcWebCommandProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_aboutCommandProcessor), scall('JcAboutCommandProcessor', jm_getInstance, [])),
        set(fld(this, f_WEB_VIEW_ACTIVITY), "org.allbinary.android.activity.WebViewActivity"),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcWebCommandProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWebCommandProcessor', 'instance'))]).

    
jmethod('JcWebCommandProcessor', i, jm_process, [l_midletCommandListener, l_command, l_canvas],
    [nop,
        try([
            local(l_context, send(fld(this, f_aboutCommandProcessor), jm_getContext, [])),
            local(l_intent, new('JcIntent', [l_context, send(send(scall('JcTsUtil', jm_getInstance, []), jm_getClassClassLoader, [this]), jm_loadClass, [fld(this, f_WEB_VIEW_ACTIVITY)])])),
            do(send(l_intent, jm_putExtra, [fld(fld(this, f_aboutCommandProcessor), f_URL), send(fld(this, f_list), jm_removeAt, [0])])),
            do(send(l_intent, jm_setFlags, [sf('JcIntent', 'FLAG_ACTIVITY_NEW_TASK')])),
            do(send(l_context, jm_startActivity, [l_intent]))], [c(['JcClassNotFoundException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "process", l_e]))])], none)]).

