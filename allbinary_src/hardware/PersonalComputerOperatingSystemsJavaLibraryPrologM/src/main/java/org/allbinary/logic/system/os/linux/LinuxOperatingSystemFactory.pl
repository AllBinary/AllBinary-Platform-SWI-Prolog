% Generated Code Do Not Modify

jclass('JcLinuxOperatingSystemFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.system.os.linux', class).

jmethod('JcLinuxOperatingSystemFactory', s, jclinit, [],
    [nop,
        set(sf('JcLinuxOperatingSystemFactory', 'instance'), new('JcLinuxOperatingSystemFactory', []))]).

    
jmethod('JcLinuxOperatingSystemFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLinuxOperatingSystemFactory', 'instance'))]).

    
jmethod('JcLinuxOperatingSystemFactory', s, jnew, [],
    [ret(alloc('JcLinuxOperatingSystemFactory', jinit_JcLinuxOperatingSystemFactory, [], false))]).

jmethod('JcLinuxOperatingSystemFactory', i, jinit_JcLinuxOperatingSystemFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcLinuxOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        try([
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            local(l_osName, send(scall('JcSystemProperties', jm_getInstance, []), jm_getName, [])),
            local(l_operatingSystemInterface, null),
            if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_LINUX)]), 0), [
                set(l_operatingSystemInterface, new('JcLinuxOS', []))], [
                if(send(l_operatingSystems, jm_isUnknownSpecificOSAllowed, []), [
                    set(l_operatingSystemInterface, new('JcLinuxOS', []))], [
                    throw(new('JcException', [cat(str("Specific Linux OS Not Supported: "), str(l_osName))]))])]),
            ret(l_operatingSystemInterface)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'))])], none)]).

