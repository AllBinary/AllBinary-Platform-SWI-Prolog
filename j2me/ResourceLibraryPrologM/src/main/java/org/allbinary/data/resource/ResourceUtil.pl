% Generated Code Do Not Modify

jclass('JcResourceUtil', 'JObject', [], [f_logUtil = null], ['classLoader' = null, 'instance' = null], 'org.allbinary.data.resource', class).

jmethod('JcResourceUtil', s, jclinit, [],
    [nop,
        set(sf('JcResourceUtil', 'classLoader'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(sf('JcResourceUtil', 'instance'), new('JcResourceUtil', []))]).

    
jmethod('JcResourceUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcResourceUtil', 'instance'))]).

    
jmethod('JcResourceUtil', s, jnew, [],
    [ret(alloc('JcResourceUtil', jinit_JcResourceUtil, [], false))]).

jmethod('JcResourceUtil', i, jinit_JcResourceUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcResourceUtil', i, jm_setLoadingPaths, [l_path, l_ext],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED), this, "setLoadingPaths"]))]).

    
jmethod('JcResourceUtil', i, jm_setClassLoader, [l_classLoader],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Resource Loader: "]), jm_append, [send(send(l_classLoader, jm_getClass, []), jm_getName, [])]), jm_toString, []), this, "setClassLoader"])),
        set(sf('JcResourceUtil', 'classLoader'), l_classLoader)]).

    
jmethod('JcResourceUtil', i, jm_getResourceAsStream, [l_resource],
    [nop,
        local(l_inputStream, send(this, jm_getResourceAsStreamAtStart, [l_resource, 2])),
        if(eq(l_inputStream, null), [
            set(l_inputStream, send(this, jm_getResourceAsStreamAtStart, [l_resource, 1])),
            if(eq(l_inputStream, null), [
                throw(new('JcException', [send(send(send(new('JcStringMaker', []), jm_append, ["Unable to obtain: "]), jm_append, [l_resource]), jm_toString, [])]))], [])], []),
        ret(l_inputStream)]).

    
jmethod('JcResourceUtil', i, jm_getResourceAsStreamAtStart, [l_resource, l_startIndex],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_index, send(l_resource, jm_indexOf, [fld(l_commonSeps, f_COLON)])),
        local(l_resourcePath, send(l_resource, jm_substring, [bin(i, add, l_index, l_startIndex)])),
        local(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
        if(ne(l_inputStream, null), [
            ret(l_inputStream)], []),
        local(l_classLoader, sf('JcResourceUtil', 'classLoader')),
        set(l_inputStream, send(l_classLoader, jm_getResourceAsStream, [l_resourcePath])),
        if(ne(l_inputStream, null), [
            ret(l_inputStream)], []),
        set(l_inputStream, send(send(scall('JcThread', jm_currentThread, []), jm_getContextClassLoader, []), jm_getResourceAsStream, [l_resourcePath])),
        if(ne(l_inputStream, null), [
            ret(l_inputStream)], []),
        ret(l_inputStream)]).

    
jmethod('JcResourceUtil', i, jm_addResource, [l_resource, l_value],
    [nop]).

