% Generated Code Do Not Modify

jclass('JcOperatingSystemFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_genericOperatingSystem = null, f_hasDetected = false], ['instance' = null], 'org.allbinary.logic.system.os', class).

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
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_genericOperatingSystem), sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM')),
        set(fld(this, f_hasDetected), false)]).

    
jmethod('JcOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        try([
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            local(l_systemProperties, scall('JcSystemProperties', jm_getInstance, [])),
            local(l_osName, send(l_systemProperties, jm_getName, [])),
            local(l_osArch, send(l_systemProperties, jm_getArch, [])),
            local(l_osVersion, send(l_systemProperties, jm_getVersion, [])),
            if(not(fld(this, f_hasDetected)), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("osName: "), str(l_osName)), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)])),
                set(fld(this, f_hasDetected), true),
                if(cmp(ge, send(l_osName, jm_indexOf, [fld(l_operatingSystems, f_LINUX)]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Found a Linux OS", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
                    set(fld(this, f_genericOperatingSystem), send(scall('JcLinuxOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []))], [
                    if(cmp(ge, send(l_osName, jm_indexOf, [fld(l_operatingSystems, f_WINDOWS)]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Found a Windows OS", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
                    set(fld(this, f_genericOperatingSystem), send(scall('JcWindowsOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []))], [
                    if(cmp(ge, send(l_osName, jm_indexOf, [fld(l_operatingSystems, f_SOLARIS)]), 0), [
                    if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                        do(send(fld(this, f_logUtil), jm_putF, ["Found a Solaris OS", this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)]))], []),
                    set(fld(this, f_genericOperatingSystem), send(scall('JcSolarisOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []))], [
                    throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["OS Not Supported: "]), jm_append, [l_osName]), jm_toString, [])]))])])]),
                local(l_log, scall('JcLogFactory', jm_getInstanceF, [send(send(send(new('JcStringMaker', []), jm_append, ["OperatingSystem Info: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_genericOperatingSystem)])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE)])),
                do(rt(println, [str(send(l_log, jm_toString, []))])),
                do(send(fld(this, f_logUtil), jm_putL, [l_log]))], []),
            ret(fld(this, f_genericOperatingSystem))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_GET_INSTANCE), l_e]))], []),
            ret(sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'))])], none)]).

