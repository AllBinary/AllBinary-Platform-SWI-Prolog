% Generated Code Do Not Modify

jclass('JcSystemHardwareFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_hardwareInterface = null], ['instance' = null], 'org.allbinary.logic.system.hardware', class).

jmethod('JcSystemHardwareFactory', s, jclinit, [],
    [nop,
        set(sf('JcSystemHardwareFactory', 'instance'), new('JcSystemHardwareFactory', []))]).

    
jmethod('JcSystemHardwareFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSystemHardwareFactory', 'instance'))]).

    
jmethod('JcSystemHardwareFactory', s, jnew, [],
    [ret(alloc('JcSystemHardwareFactory', jinit_JcSystemHardwareFactory, [], false))]).

jmethod('JcSystemHardwareFactory', i, jinit_JcSystemHardwareFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_hardwareInterface), scall('JcNoHardware', jm_getInstance, []))]).

    
jmethod('JcSystemHardwareFactory', i, jm_getInstance, [l_operatingSystemInterface],
    [nop,
        try([
            if(eq(fld(this, f_hardwareInterface), scall('JcNoHardware', jm_getInstance, [])), [
                set(fld(this, f_hardwareInterface), send(scall('JcHardwareFactory', jm_getInstance, []), jm_getInstance, [l_operatingSystemInterface]))], []),
            do(send(fld(this, f_logUtil), jm_putF, ["Found Hardware", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none),
        ret(fld(this, f_hardwareInterface))]).

    
jmethod('JcSystemHardwareFactory', s, jm_static_toString, [],
    [nop,
        local(l_systemHardwareFactory, scall('JcSystemHardwareFactory', jm_getInstance, [])),
        local(l_osBuffer, new('JcStringMaker', [])),
        do(send(l_osBuffer, jm_append, [jesc("Hardware Info: \\n")])),
        if(ne(fld(l_systemHardwareFactory, f_hardwareInterface), null), [
            do(send(l_osBuffer, jm_append, [send(fld(l_systemHardwareFactory, f_hardwareInterface), jm_toString, [])]))], [
            do(send(l_osBuffer, jm_append, [fld(scall('JcStringUtil', jm_getInstance, []), f_NULL_STRING)]))]),
        ret(send(l_osBuffer, jm_toString, []))]).

