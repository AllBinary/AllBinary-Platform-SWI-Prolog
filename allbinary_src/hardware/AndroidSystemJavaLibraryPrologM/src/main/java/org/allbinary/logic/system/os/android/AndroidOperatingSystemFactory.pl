% Generated Code Do Not Modify

jclass('JcAndroidOperatingSystemFactory', 'JObject', [], [f_logUtil = null, f_tsUtil = null], ['instance' = null], 'org.allbinary.logic.system.os.android', class).

jmethod('JcAndroidOperatingSystemFactory', s, jclinit, [],
    [nop,
        set(sf('JcAndroidOperatingSystemFactory', 'instance'), new('JcAndroidOperatingSystemFactory', []))]).

    
jmethod('JcAndroidOperatingSystemFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAndroidOperatingSystemFactory', 'instance'))]).

    
jmethod('JcAndroidOperatingSystemFactory', s, jnew, [],
    [ret(alloc('JcAndroidOperatingSystemFactory', jinit_JcAndroidOperatingSystemFactory, [], false))]).

jmethod('JcAndroidOperatingSystemFactory', i, jinit_JcAndroidOperatingSystemFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, []))]).

    
jmethod('JcAndroidOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        try([
            local(l_GenericOperatingSystem, null),
            local(l_systemProperties, scall('JcSystemProperties', jm_getInstance, [])),
            local(l_osName, send(l_systemProperties, jm_getName, [])),
            if(eq(send(fld(this, f_tsUtil), jm_compareTo, [l_osName, fld(scall('JcOperatingSystems', jm_getInstance, []), f_ANDROID)]), 0), [
                set(l_GenericOperatingSystem, new('JcAndroidOS', []))], [
                if(send(scall('JcOperatingSystems', jm_getInstance, []), jm_isUnknownSpecificOSAllowed, []), [
                    set(l_GenericOperatingSystem, new('JcAndroidOS', []))], [
                    throw(new('JcException', [cat(str("Specific Android OS Not Supported: "), str(l_osName))]))])]),
            ret(l_GenericOperatingSystem)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, ["Failed to get OperatingSystem returning NoOperatingSystem", this, fld(l_commonStrings, f_GET_INSTANCE), l_e])),
            ret(sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'))])], none)]).

