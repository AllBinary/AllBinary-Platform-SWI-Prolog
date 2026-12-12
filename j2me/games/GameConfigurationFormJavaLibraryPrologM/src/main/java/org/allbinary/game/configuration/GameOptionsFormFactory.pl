% Generated Code Do Not Modify

jclass('JcGameOptionsFormFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.game.configuration', class).

jmethod('JcGameOptionsFormFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameOptionsFormFactory', 'instance'), new('JcGameOptionsFormFactory', []))]).

    
jmethod('JcGameOptionsFormFactory', s, jnew, [],
    [ret(alloc('JcGameOptionsFormFactory', jinit_JcGameOptionsFormFactory, [], false))]).

jmethod('JcGameOptionsFormFactory', i, jinit_JcGameOptionsFormFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcGameOptionsFormFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameOptionsFormFactory', 'instance'))]).

    
jmethod('JcGameOptionsFormFactory', i, jm_init, [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor],
    [nop,
        try([
            ret(new('JcGameOptionsForm', [l_commandListener, l_title, l_backgrounBasicColor, l_foregroundBasicColor]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_INIT), l_e])),
            ret(scall('JcCommandForm', jm_getNullCommandForm, []))])], none)]).

