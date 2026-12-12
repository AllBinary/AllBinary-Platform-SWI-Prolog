% Generated Code Do Not Modify

jclass('JcWebCommandProcessor', 'JObject', [], [f_logUtil = null, f_aboutCommandProcessor = null, f_list = null], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcWebCommandProcessor', s, jclinit, [],
    [nop,
        set(sf('JcWebCommandProcessor', 'instance'), new('JcWebCommandProcessor', []))]).

jmethod('JcWebCommandProcessor', s, jnew, [],
    [ret(alloc('JcWebCommandProcessor', jinit_JcWebCommandProcessor, [], false))]).

jmethod('JcWebCommandProcessor', i, jinit_JcWebCommandProcessor, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_aboutCommandProcessor), scall('JcAboutCommandProcessor', jm_getInstance, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcWebCommandProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWebCommandProcessor', 'instance'))]).

    
jmethod('JcWebCommandProcessor', i, jm_process, [l_midletCommandListener, l_command, l_canvas],
    [nop,
        try([
            if(and(scall('JcDesktop', jm_isDesktopSupported, []), send(scall('JcDesktop', jm_getDesktop, []), jm_isSupported, [fld(sf('JcDesktop', 'Action'), f_BROWSE)])), [
                do(send(scall('JcDesktop', jm_getDesktop, []), jm_browse, [new('JcURI', [send(fld(this, f_list), jm_removeAt, [0])])]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_PROCESS), l_e]))])], none)]).

