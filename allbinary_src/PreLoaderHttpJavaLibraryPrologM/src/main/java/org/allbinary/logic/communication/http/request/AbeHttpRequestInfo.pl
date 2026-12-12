% Generated Code Do Not Modify

jclass('JcAbeHttpRequestInfo', 'JObject', [], [f_NAME = null, f_abeHttpRequestInfoData = null, f_commonSeps = null, f_httpUserAgent = null, f_remoteAddress = null, f_remoteHost = null, f_remoteHostByAddr = null, f_remotePort = null, f_requestedFilePath = null], [], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcAbeHttpRequestInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcAbeHttpRequestInfo', s, jnew, [l_hashMap],
    [ret(alloc('JcAbeHttpRequestInfo', jinit_JcAbeHttpRequestInfo, [l_hashMap], false))]).

jmethod('JcAbeHttpRequestInfo', i, jinit_JcAbeHttpRequestInfo, [l_hashMap],
    [ret(overload(this, [jinit_JcAbeHttpRequestInfo__1, jinit_JcAbeHttpRequestInfo__2], [['L:JcHashMap'], ['L:JcHttpServletRequest']], [l_hashMap]))]).

jmethod('JcAbeHttpRequestInfo', i, jinit_JcAbeHttpRequestInfo__1, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "AbeHttpRequestInfo"),
        set(fld(this, f_abeHttpRequestInfoData), scall('JcAbeHttpRequestInfoData', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_httpUserAgent), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [fld(fld(this, f_abeHttpRequestInfoData), f_HTTP_USER_AGENT)])])),
        set(fld(this, f_remoteAddress), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_ADDRESS)])])),
        set(fld(this, f_remoteHost), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_HOST)])])),
        set(fld(this, f_remoteHostByAddr), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_HOST_BY_ADDRESS)])])),
        set(fld(this, f_remotePort), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_PORT)])])),
        set(fld(this, f_requestedFilePath), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [fld(fld(this, f_abeHttpRequestInfoData), f_REQUEST_FILE_PATH)])]))]).

    
jmethod('JcAbeHttpRequestInfo', i, jinit_JcAbeHttpRequestInfo__2, [l_httpServletRequest],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "AbeHttpRequestInfo"),
        set(fld(this, f_abeHttpRequestInfoData), scall('JcAbeHttpRequestInfoData', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_httpUserAgent), fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_enumuration, send(l_httpServletRequest, jm_getHeaderNames, [])),
        while(send(l_enumuration, jm_hasMoreElements, []), [
            local(l_key, send(l_enumuration, jm_nextElement, [])),
            local(l_value, send(l_httpServletRequest, jm_getHeader, [l_key])),
            if(cmp(ge, send(l_key, jm_indexOf, ["user"]), 0), [
                set(fld(this, f_httpUserAgent), cat(str(cat(str(cat(str("key: "), str(l_key))), str(" value: "))), str(l_value)))], [])]),
        set(fld(this, f_remoteHostByAddr), fld(l_stringUtil, f_EMPTY_STRING)),
        set(fld(this, f_remoteAddress), send(l_httpServletRequest, jm_getRemoteAddr, [])),
        set(fld(this, f_remoteHost), send(l_httpServletRequest, jm_getRemoteHost, [])),
        set(fld(this, f_requestedFilePath), send(l_httpServletRequest, jm_getServletPath, [])),
        set(fld(this, f_remotePort), str(send(l_httpServletRequest, jm_getRemotePort, [])))]).

    
jmethod('JcAbeHttpRequestInfo', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_abeHttpRequestInfoData), f_HTTP_USER_AGENT), fld(this, f_httpUserAgent)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_ADDRESS), fld(this, f_remoteAddress)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_HOST), fld(this, f_remoteHost)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_HOST_BY_ADDRESS), fld(this, f_remoteHostByAddr)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_PORT), fld(this, f_remotePort)])),
        do(send(l_hashMap, jm_put, [fld(fld(this, f_abeHttpRequestInfoData), f_REQUEST_FILE_PATH), fld(this, f_requestedFilePath)])),
        ret(l_hashMap)]).

    
jmethod('JcAbeHttpRequestInfo', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [fld(this, f_httpUserAgent)])),
        do(send(l_vector, jm_add, [fld(this, f_remoteAddress)])),
        do(send(l_vector, jm_add, [fld(this, f_remoteHost)])),
        do(send(l_vector, jm_add, [fld(this, f_remoteHostByAddr)])),
        do(send(l_vector, jm_add, [fld(this, f_remotePort)])),
        do(send(l_vector, jm_add, [fld(this, f_requestedFilePath)])),
        ret(l_vector)]).

    
jmethod('JcAbeHttpRequestInfo', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_NAME)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(fld(this, f_abeHttpRequestInfoData), f_HTTP_USER_AGENT)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(this, f_httpUserAgent)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_ADDRESS)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(this, f_remoteAddress)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_HOST)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(this, f_remoteHost)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_HOST_BY_ADDRESS)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(this, f_remoteHostByAddr)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(fld(this, f_abeHttpRequestInfoData), f_REMOTE_PORT)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(this, f_remotePort)]), jm_append, [fld(fld(this, f_commonSeps), f_SPACE)]), jm_append, [fld(fld(this, f_abeHttpRequestInfoData), f_REQUEST_FILE_PATH)]), jm_append, [fld(fld(this, f_commonSeps), f_COLON_SEP)]), jm_append, [fld(this, f_requestedFilePath)]), jm_toString, []))]).

