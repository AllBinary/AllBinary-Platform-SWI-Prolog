% Generated Code Do Not Modify

jclass('JcOperatingSystemFactory', 'JObject', [], [f_logUtil = null, f_genericOperatingSystem = null], ['instance' = null], 'org.allbinary.logic.system.os', class).

jmethod('JcOperatingSystemFactory', s, jclinit, [],
    [nop,
        set(sf('JcOperatingSystemFactory', 'instance'), new('JcOperatingSystemFactory', []))]).

    
jmethod('JcOperatingSystemFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOperatingSystemFactory', 'instance'))]).

    
jmethod('JcOperatingSystemFactory', s, jnew, [],
    [ret(alloc('JcOperatingSystemFactory', jinit_JcOperatingSystemFactory, [], false))]).

jmethod('JcOperatingSystemFactory', i, jinit_JcOperatingSystemFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_genericOperatingSystem), sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'))]).

    
jmethod('JcOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_osString, send(send(send(new('JcStringMaker', []), jm_append, ["OperatingSystem Info: "]), jm_append, [send(fld(this, f_genericOperatingSystem), jm_toString, [])]), jm_toString, [])),
            do(rt(println, [str(l_osString)])),
            do(send(fld(this, f_logUtil), jm_putF, [l_osString, this, fld(l_commonStrings, f_GET_INSTANCE)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))])], none),
        ret(fld(this, f_genericOperatingSystem))]).

