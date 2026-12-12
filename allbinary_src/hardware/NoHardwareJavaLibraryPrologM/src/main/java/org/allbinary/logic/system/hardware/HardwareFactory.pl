% Generated Code Do Not Modify

jclass('JcHardwareFactory', 'JObject', [], [f_SINGLETON = null], ['instance' = null], 'org.allbinary.logic.system.hardware', class).

jmethod('JcHardwareFactory', s, jclinit, [],
    [nop,
        set(sf('JcHardwareFactory', 'instance'), new('JcHardwareFactory', []))]).

    
jmethod('JcHardwareFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHardwareFactory', 'instance'))]).

    
jmethod('JcHardwareFactory', s, jnew, [],
    [ret(alloc('JcHardwareFactory', jinit_JcHardwareFactory, [], false))]).

jmethod('JcHardwareFactory', i, jinit_JcHardwareFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_SINGLETON), scall('JcNoHardware', jm_getInstance, []))]).

    
jmethod('JcHardwareFactory', i, jm_getInstance, [l_os],
    [nop,
        try([
            ret(fld(this, f_SINGLETON))], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

