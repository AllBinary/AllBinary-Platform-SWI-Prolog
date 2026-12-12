% Generated Code Do Not Modify

jclass('JcSolarisOperatingSystemFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.system.os.solaris', class).

jmethod('JcSolarisOperatingSystemFactory', s, jclinit, [],
    [nop,
        set(sf('JcSolarisOperatingSystemFactory', 'instance'), new('JcSolarisOperatingSystemFactory', []))]).

    
jmethod('JcSolarisOperatingSystemFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSolarisOperatingSystemFactory', 'instance'))]).

    
jmethod('JcSolarisOperatingSystemFactory', s, jnew, [],
    [ret(alloc('JcSolarisOperatingSystemFactory', jinit_JcSolarisOperatingSystemFactory, [], false))]).

jmethod('JcSolarisOperatingSystemFactory', i, jinit_JcSolarisOperatingSystemFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcSolarisOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        try([
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            local(l_osName, send(scall('JcSystemProperties', jm_getInstance, []), jm_getName, [])),
            local(l_operatingSystemInterface, null),
            if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_SOLARIS)]), 0), [
                set(l_operatingSystemInterface, new('JcSolarisOS', []))], [
                if(send(l_operatingSystems, jm_isUnknownSpecificOSAllowed, []), [
                    set(l_operatingSystemInterface, new('JcSolarisOS', []))], [
                    throw(new('JcException', [cat(str("Specific Solaris OS Not Supported: "), str(l_osName))]))])]),
            ret(l_operatingSystemInterface)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'))])], none)]).

