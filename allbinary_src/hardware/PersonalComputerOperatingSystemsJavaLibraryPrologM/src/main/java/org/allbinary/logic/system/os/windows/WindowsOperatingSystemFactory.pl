% Generated Code Do Not Modify

jclass('JcWindowsOperatingSystemFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.logic.system.os.windows', class).

jmethod('JcWindowsOperatingSystemFactory', s, jclinit, [],
    [nop,
        set(sf('JcWindowsOperatingSystemFactory', 'instance'), new('JcWindowsOperatingSystemFactory', []))]).

    
jmethod('JcWindowsOperatingSystemFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWindowsOperatingSystemFactory', 'instance'))]).

    
jmethod('JcWindowsOperatingSystemFactory', s, jnew, [],
    [ret(alloc('JcWindowsOperatingSystemFactory', jinit_JcWindowsOperatingSystemFactory, [], false))]).

jmethod('JcWindowsOperatingSystemFactory', i, jinit_JcWindowsOperatingSystemFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcWindowsOperatingSystemFactory', i, jm_getOperatingSystemInstance, [],
    [nop,
        try([
            local(l_operatingSystems, scall('JcOperatingSystems', jm_getInstance, [])),
            local(l_osName, send(scall('JcSystemProperties', jm_getInstance, []), jm_getName, [])),
            local(l_operatingSystemInterface, null),
            if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_WINDOWS_NT)]), 0), [
                set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_WINDOWS_10)]), 0), [
                set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_WINDOWS_11)]), 0), [
                set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_WINDOWS2000)]), 0), [
                set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_WINDOWS_XP)]), 0), [
                set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                if(eq(send(l_osName, jm_compareTo, [fld(l_operatingSystems, f_WINDOWS_VISTA)]), 0), [
                set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                if(send(l_operatingSystems, jm_isUnknownSpecificOSAllowed, []), [
                    set(l_operatingSystemInterface, new('JcWindowsOS', []))], [
                    throw(new('JcException', [cat(str("Specific Windows OS Not Supported: "), str(l_osName))]))])])])])])])]),
            ret(l_operatingSystemInterface)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(sf('JcNoOperatingSystem', 'NO_OPERATING_SYSTEM'))])], none)]).

