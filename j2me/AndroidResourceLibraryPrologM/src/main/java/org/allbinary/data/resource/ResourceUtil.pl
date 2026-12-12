% Generated Code Do Not Modify

jclass('JcResourceUtil', 'JObject', [], [f_logUtil = null, f_context = null, f_resources = null, f_hashMap = null], ['instance' = null], 'org.allbinary.data.resource', class).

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
        set(fld(this, f_context), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(fld(this, f_resources), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(fld(this, f_hashMap), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, []))]).

    
jmethod('JcResourceUtil', i, jm_setLoadingPaths, [l_path, l_ext],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED), this, "setLoadingPaths"]))]).

    
jmethod('JcResourceUtil', i, jm_getContext, [],
    [nop,
        ret(fld(this, f_context))]).

    
jmethod('JcResourceUtil', i, jm_setContextFromActivity, [l_activity],
    [nop,
        set(fld(this, f_context), l_activity)]).

    
jmethod('JcResourceUtil', i, jm_setContext, [l_aContext],
    [nop,
        set(fld(this, f_context), l_aContext)]).

    
jmethod('JcResourceUtil', i, jm_getResourceId, [l_resource],
    [nop,
        local(l_value, send(fld(this, f_hashMap), jm_get, [l_resource])),
        if(ne(scall('JcDebugFactory', jm_getInstance, []), scall('JcNoDebug', jm_getInstance, [])), [
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(new('JcStringMaker', []), jm_append, [l_resource]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)]), jm_append, [send(l_value, jm_toString, [])]), jm_toString, []), this, "getResourceId"]))], []),
        ret(l_value)]).

    
jmethod('JcResourceUtil', i, jm_addResource, [l_resource, l_value],
    [nop,
        if(ne(scall('JcDebugFactory', jm_getInstance, []), scall('JcNoDebug', jm_getInstance, [])), [
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(new('JcStringMaker', []), jm_append, [l_resource]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_COLON)]), jm_append, [send(l_value, jm_toString, [])]), jm_toString, []), this, "addResource"])),
            if(send(this, jm_containsDuplicate, [l_resource, l_value]), [
                do(scall('JcForcedLogUtil', jm_log, [send(send(send(new('JcStringMaker', []), jm_append, ["Found Duplicate Resource: "]), jm_append, [l_resource]), jm_toString, []), this]))], [])], []),
        do(send(fld(this, f_hashMap), jm_put, [l_resource, l_value]))]).

    
jmethod('JcResourceUtil', i, jm_containsDuplicate, [l_resource, l_value],
    [nop,
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [fld(this, f_hashMap)])),
        for([local(l_index, alen(l_objectArray))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_integer, send(fld(this, f_hashMap), jm_get, [idx(l_objectArray, l_index)])),
            if(ne(l_resource, idx(l_objectArray, l_index)), [
                if(ne(l_value, l_integer), [
                    if(eq(send(l_value, jm_intValue, []), send(l_integer, jm_intValue, [])), [
                        ret(true)], [])], [])], [])]),
        ret(false)]).

    
jmethod('JcResourceUtil', i, jm_setResources, [l_resources],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Resource Loader: "]), jm_append, [send(send(l_resources, jm_getClass, []), jm_getName, [])]), jm_toString, []), this, "setResources"])),
        set(fld(this, f_resources), l_resources)]).

    
jmethod('JcResourceUtil', i, jm_getResourceAsStream, [l_resource],
    [nop,
        local(l_integer, send(fld(this, f_hashMap), jm_get, [l_resource])),
        local(l_id, send(l_integer, jm_intValue, [])),
        local(l_resources, fld(this, f_resources)),
        local(l_inputStream, send(l_resources, jm_openRawResource, [l_id])),
        if(ne(l_inputStream, null), [
            ret(l_inputStream)], []),
        ret(l_inputStream)]).

