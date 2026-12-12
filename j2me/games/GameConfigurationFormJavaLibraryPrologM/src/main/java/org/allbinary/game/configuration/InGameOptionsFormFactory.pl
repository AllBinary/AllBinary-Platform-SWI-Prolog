% Generated Code Do Not Modify

jclass('JcInGameOptionsFormFactory', 'JObject', [], [f_logUtil = null, f_SINGLETON = null], ['instance' = null], 'org.allbinary.game.configuration', class).

jmethod('JcInGameOptionsFormFactory', s, jclinit, [],
    [nop,
        set(sf('JcInGameOptionsFormFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcInGameOptionsFormFactory', s, jnew, [],
    [ret(alloc('JcInGameOptionsFormFactory', jinit_JcInGameOptionsFormFactory, [], false))]).

jmethod('JcInGameOptionsFormFactory', i, jinit_JcInGameOptionsFormFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_SINGLETON), scall('JcCommandForm', jm_getNullCommandForm, []))]).

    
jmethod('JcInGameOptionsFormFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcInGameOptionsFormFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcInGameOptionsFormFactory', 'instance'), new('JcInGameOptionsFormFactory', []))], []),
        ret(sf('JcInGameOptionsFormFactory', 'instance'))]).

    
jmethod('JcInGameOptionsFormFactory', i, jm_init, [l_commandListener, l_initInterface, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        try([
            if(eq(fld(this, f_SINGLETON), scall('JcCommandForm', jm_getNullCommandForm, [])), [
                do(send(l_initInterface, jm_init, [])),
                set(fld(this, f_SINGLETON), new('JcInGameOptionsForm', [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_INIT), l_e]))])], none)]).

    
jmethod('JcInGameOptionsFormFactory', i, jm_get, [],
    [nop,
        ret(fld(this, f_SINGLETON))]).

