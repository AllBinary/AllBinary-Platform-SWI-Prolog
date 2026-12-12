% Generated Code Do Not Modify

jclass('JcOperatingSystemFactory', 'JObject', [], [f_logUtil = null, f_genericOperatingSystem = null, f_hasDetected = false], ['instance' = null], 'org.allbinary.logic.system.os', class).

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
        set(fld(this, f_genericOperatingSystem), sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM')),
        set(fld(this, f_hasDetected), false)]).

    
jmethod('JcOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        try([
            local(l_systemProperties, scall('JcSystemProperties', jm_getInstance, [])),
            local(l_osName, send(l_systemProperties, jm_getName, [])),
            if(not(fld(this, f_hasDetected)), [
                set(fld(this, f_hasDetected), true),
                if(cmp(ge, send(l_osName, jm_indexOf, [fld(scall('JcOperatingSystems', jm_getInstance, []), f_ANDROID)]), 0), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Found a Android OS", this, fld(l_commonStrings, f_GET_INSTANCE)])),
                    set(fld(this, f_genericOperatingSystem), send(scall('JcAndroidOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Operating System Info: "]), jm_append, [send(fld(this, f_genericOperatingSystem), jm_toString, [])]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)]))], [
                    if(cmp(ge, send(l_osName, jm_indexOf, [fld(scall('JcOperatingSystems', jm_getInstance, []), f_HARMONY)]), 0), [
                    do(send(fld(this, f_logUtil), jm_putF, ["Found a Harmony OS", this, fld(l_commonStrings, f_GET_INSTANCE)])),
                    set(fld(this, f_genericOperatingSystem), send(scall('JcAndroidOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, [])),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Operating System Info: "]), jm_append, [send(fld(this, f_genericOperatingSystem), jm_toString, [])]), jm_toString, []), this, fld(l_commonStrings, f_GET_INSTANCE)]))], [
                    throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["OS Not Supported: "]), jm_append, [l_osName]), jm_toString, [])]))])])], [])], [c(['JcException'], l_e, [
            set(fld(this, f_genericOperatingSystem), sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM')),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))])], none),
        ret(fld(this, f_genericOperatingSystem))]).

