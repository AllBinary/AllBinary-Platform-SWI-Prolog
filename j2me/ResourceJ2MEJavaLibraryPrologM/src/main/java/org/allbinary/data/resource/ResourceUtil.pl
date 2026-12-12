% Generated Code Do Not Modify

jclass('JcResourceUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.data.resource', class).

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
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcResourceUtil', i, jm_setLoadingPaths, [l_path, l_ext],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED), this, "setLoadingPaths"]))]).

    
jmethod('JcResourceUtil', i, jm_getResourceAsStream, [l_resource],
    [nop,
        local(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resource])),
        if(eq(l_inputStream, null), [
            set(l_inputStream, send(this, jm_getResourceAsStreamAtStart, [l_resource, 2])),
            if(eq(l_inputStream, null), [
                set(l_inputStream, send(this, jm_getResourceAsStreamAtStart, [l_resource, 1])),
                if(eq(l_inputStream, null), [
                    local(l_stringMaker, new('JcStringMaker', [])),
                    local(l_index, sendh(l_resource, jm_lastIndexOf, [47], ['C'])),
                    local(l_resourcePath, send(l_resource, jm_substring, [bin(i, add, l_index, 1)])),
                    set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                    if(eq(l_inputStream, null), [
                        set(l_resourcePath, send(l_resource, jm_substring, [l_index])),
                        set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                        if(eq(l_inputStream, null), [
                            local(l_RES, "res"),
                            set(l_resourcePath, send(send(send(l_stringMaker, jm_append, [l_RES]), jm_append, [send(l_resource, jm_substring, [l_index])]), jm_toString, [])),
                            set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                            if(eq(l_inputStream, null), [
                                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                                set(l_resourcePath, send(send(send(send(l_stringMaker, jm_append, ["/"]), jm_append, [l_RES]), jm_append, [send(l_resource, jm_substring, [l_index])]), jm_toString, [])),
                                set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                                local(l_COLON, fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)),
                                if(eq(l_inputStream, null), [
                                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                                    set(l_resourcePath, send(send(send(send(l_stringMaker, jm_append, [l_RES]), jm_append, [l_COLON]), jm_append, [send(l_resource, jm_substring, [l_index])]), jm_toString, [])),
                                    set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                                    if(eq(l_inputStream, null), [
                                        do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                                        set(l_resourcePath, send(send(send(send(l_stringMaker, jm_append, [l_RES]), jm_append, [l_COLON]), jm_append, [send(l_resource, jm_substring, [bin(i, add, l_index, 1)])]), jm_toString, [])),
                                        set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                                        if(eq(l_inputStream, null), [
                                            local(l_RESOURCE_STRING, "resource"),
                                            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                                            set(l_resourcePath, send(send(send(send(l_stringMaker, jm_append, [l_RESOURCE_STRING]), jm_append, [l_COLON]), jm_append, [send(l_resource, jm_substring, [l_index])]), jm_toString, [])),
                                            set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                                            if(eq(l_inputStream, null), [
                                                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                                                set(l_resourcePath, send(send(send(send(l_stringMaker, jm_append, [l_RESOURCE_STRING]), jm_append, [l_COLON]), jm_append, [send(l_resource, jm_substring, [bin(i, add, l_index, 1)])]), jm_toString, [])),
                                                set(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
                                                if(eq(l_inputStream, null), [
                                                    do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                                                    throw(new('JcException', [send(send(send(l_stringMaker, jm_append, ["Unable to obtain: "]), jm_append, [l_resource]), jm_toString, [])]))], [])], [])], [])], [])], [])], [])], [])], [])], [])], [])], []),
        ret(l_inputStream)]).

    
jmethod('JcResourceUtil', i, jm_getResourceAsStreamAtStart, [l_resource, l_startIndex],
    [nop,
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_index, send(l_resource, jm_indexOf, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)])),
        local(l_resourcePath, send(l_resource, jm_substring, [bin(i, add, l_index, l_startIndex)])),
        local(l_inputStream, send(send(l_resource, jm_getClass, []), jm_getResourceAsStream, [l_resourcePath])),
        if(ne(l_inputStream, null), [
            ret(l_inputStream)], []),
        ret(l_inputStream)]).

    
jmethod('JcResourceUtil', i, jm_addResource, [l_resource, l_value],
    [nop]).

