% Generated Code Do Not Modify

jclass('JcResourceUtil', 'JObject', [], [f_logUtil = null, f_path = null, f_ext = null], ['instance' = null], 'org.allbinary.data.resource', class).

jmethod('JcResourceUtil', s, jclinit, [],
    [nop,
        set(sf('JcResourceUtil', 'instance'), new('JcResourceUtil', []))]).

    
jmethod('JcResourceUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcResourceUtil', 'instance'))]).

    
jmethod('JcResourceUtil', s, jnew, [],
    [ret(alloc('JcResourceUtil', jinit_JcResourceUtil, [], false))]).

jmethod('JcResourceUtil', i, jinit_JcResourceUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_path), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_ext), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcResourceUtil', i, jm_setLoadingPaths, [l_path, l_ext],
    [nop,
        set(fld(this, f_path), l_path),
        set(fld(this, f_ext), l_ext)]).

    
jmethod('JcResourceUtil', i, jm_setClassLoader, [l_classLoader],
    [nop]).

    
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
        local(l_inputStream, new('JcFileInputStream', [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_path)]), jm_append, [l_resource]), jm_append, [fld(this, f_ext)]), jm_toString, [])])),
        if(ne(l_inputStream, null), [
            local(l_byteArray, newarr([send(l_inputStream, jm_available, [])], 0)),
            do(send(scall('JcStreamUtil', jm_getInstance, []), jm_getByteArray, [l_inputStream, new('JcByteArrayOutputStream', []), l_byteArray])),
            ret(new('JcByteArrayInputStream', [l_byteArray]))], []),
        ret(l_inputStream)]).

    
jmethod('JcResourceUtil', i, jm_addResource, [l_resource, l_value],
    [nop]).

