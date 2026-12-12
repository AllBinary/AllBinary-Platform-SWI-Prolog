% Generated Code Do Not Modify

jclass('JcGenericOperatingSystem', 'JObject', ['JcOperatingSystemInterface'], [f_osName = null, f_osArch = null, f_osVersion = null, f_characterSet = null, f_scalable = false], [], 'org.allbinary.logic.system.os', class).

jmethod('JcGenericOperatingSystem', s, jclinit, [],
    [nop]).

    
jmethod('JcGenericOperatingSystem', s, jnew, [],
    [ret(alloc('JcGenericOperatingSystem', jinit_JcGenericOperatingSystem, [], false))]).

jmethod('JcGenericOperatingSystem', i, jinit_JcGenericOperatingSystem, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_characterSet), new('JcCharacterSet', [])),
        set(fld(this, f_scalable), false),
        local(l_systemProperties, scall('JcSystemProperties', jm_getInstance, [])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        local(l_EMPTY_STRING, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        if(send(l_stringValidationUtil, jm_isEmpty, [send(l_systemProperties, jm_getName, [])]), [
            set(fld(this, f_osName), l_EMPTY_STRING)], [
            set(fld(this, f_osName), send(l_systemProperties, jm_getName, []))]),
        if(send(l_stringValidationUtil, jm_isEmpty, [send(l_systemProperties, jm_getArch, [])]), [
            set(fld(this, f_osArch), l_EMPTY_STRING)], [
            set(fld(this, f_osArch), send(l_systemProperties, jm_getArch, []))]),
        if(send(l_stringValidationUtil, jm_isEmpty, [send(l_systemProperties, jm_getVersion, [])]), [
            set(fld(this, f_osVersion), l_EMPTY_STRING)], [
            set(fld(this, f_osVersion), send(l_systemProperties, jm_getVersion, []))])]).

    
jmethod('JcGenericOperatingSystem', i, jm_getName, [],
    [nop,
        ret(fld(this, f_osName))]).

    
jmethod('JcGenericOperatingSystem', i, jm_getVersion, [],
    [nop,
        ret(fld(this, f_osVersion))]).

    
jmethod('JcGenericOperatingSystem', i, jm_getArch, [],
    [nop,
        ret(fld(this, f_osArch))]).

    
jmethod('JcGenericOperatingSystem', i, jm_getCharacterSet, [],
    [nop,
        ret(fld(this, f_characterSet))]).

    
jmethod('JcGenericOperatingSystem', i, jm_isOverScan, [],
    [nop,
        ret(false)]).

    
jmethod('JcGenericOperatingSystem', i, jm_getOverScanXPercent, [],
    [nop,
        ret(100)]).

    
jmethod('JcGenericOperatingSystem', i, jm_getOverScanYPercent, [],
    [nop,
        ret(100)]).

    
jmethod('JcGenericOperatingSystem', i, jm_isScalable, [],
    [nop,
        ret(fld(this, f_scalable))]).

    
jmethod('JcGenericOperatingSystem', i, jm_isAutoHide, [],
    [nop,
        ret(false)]).

    
jmethod('JcGenericOperatingSystem', i, jm_toString, [],
    [nop,
        local(l_NEW_LINE, fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)),
        local(l_osBuffer, new('JcStringMaker', [])),
        do(send(l_osBuffer, jm_append, [jesc("Operating System Info: \\n")])),
        do(send(l_osBuffer, jm_append, [send(this, jm_getName, [])])),
        do(send(l_osBuffer, jm_append, [l_NEW_LINE])),
        do(send(l_osBuffer, jm_append, [send(this, jm_getArch, [])])),
        do(send(l_osBuffer, jm_append, [l_NEW_LINE])),
        do(send(l_osBuffer, jm_append, [send(this, jm_getVersion, [])])),
        do(send(l_osBuffer, jm_append, [l_NEW_LINE])),
        do(send(l_osBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(this, jm_getCharacterSet, [])])])),
        do(send(l_osBuffer, jm_append, [l_NEW_LINE])),
        ret(send(l_osBuffer, jm_toString, []))]).

