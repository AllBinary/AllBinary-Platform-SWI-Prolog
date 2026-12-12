% Generated Code Do Not Modify

jclass('JcNumberStringHudFactory', 'JObject', [], [f_NULL_NUMBER_STRING_HUD = null], ['instance' = null], 'org.allbinary.game.ag.layer.hud.basic', class).

jmethod('JcNumberStringHudFactory', s, jclinit, [],
    [nop,
        set(sf('JcNumberStringHudFactory', 'instance'), scall('JcNullUtil', jm_getInstance, []))]).

jmethod('JcNumberStringHudFactory', s, jnew, [],
    [ret(alloc('JcNumberStringHudFactory', jinit_JcNumberStringHudFactory, [], false))]).

jmethod('JcNumberStringHudFactory', i, jinit_JcNumberStringHudFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_NUMBER_STRING_HUD), send(this, jm_createHud, []))]).

    
jmethod('JcNumberStringHudFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcNumberStringHudFactory', 'instance'), scall('JcNullUtil', jm_getInstance, [])), [
            set(sf('JcNumberStringHudFactory', 'instance'), new('JcNumberStringHudFactory', []))], []),
        ret(sf('JcNumberStringHudFactory', 'instance'))]).

    
jmethod('JcNumberStringHudFactory', i, jm_createHud, [],
    [nop,
        try([
            ret(new('JcNumberStringHud', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), 9, fld(scall('JcBasicHudFactory', jm_getInstance, []), f_ABSOLUTE), 1, 0, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_NULL_COLOR)]))], [c(['JcException'], l_e, [
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e])),
            throw(new('JcRuntimeException', []))])], none)]).

