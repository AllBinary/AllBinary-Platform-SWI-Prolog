% Generated Code Do Not Modify

jclass('JcGlobals', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.globals', class).

jmethod('JcGlobals', s, jclinit, [],
    [nop,
        set(sf('JcGlobals', 'instance'), new('JcGlobals', []))]).

    
jmethod('JcGlobals', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGlobals', 'instance'))]).

    
jmethod('JcGlobals', s, jnew, [],
    [ret(alloc('JcGlobals', jinit_JcGlobals, [], false))]).

jmethod('JcGlobals', i, jinit_JcGlobals, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcGlobals', i, jm_init, [l_classLoader, l_pathString],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_appUrlGlobals, new('JcAppUrlGlobals', [])),
        do(send(l_appUrlGlobals, jm_setWebappPath, [l_pathString])),
        do(scall('JcURLGLOBALS', jm_init, [l_appUrlGlobals])),
        do(scall('JcWebappClassLoaderInfo', jm_setLoader, [l_classLoader])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Setting Up AllBinary System Configuration Args: "])),
        do(send(l_stringBuffer, jm_append, [l_pathString])),
        do(send(l_stringBuffer, jm_append, [" ClassLoader: "])),
        do(send(l_stringBuffer, jm_append, [send(send(l_classLoader, jm_getClass, []), jm_getName, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_INIT)])),
        local(l_stringValidationUtil, scall('JcStringValidationUtil', jm_getInstance, [])),
        if(send(l_stringValidationUtil, jm_isEmpty, [l_pathString]), [
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["No Path Provided. Using Process Path: "])),
            do(send(l_stringBuffer, jm_append, [l_pathString])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_EQUALS)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_INIT)]))], []),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, ["Webapp Path Set To: "])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(l_commonStrings, f_INIT)]))]).

