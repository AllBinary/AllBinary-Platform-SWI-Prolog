% Generated Code Do Not Modify

jclass('JcHttpRequestUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcHttpRequestUtil', s, jclinit, [],
    [nop,
        set(sf('JcHttpRequestUtil', 'instance'), new('JcHttpRequestUtil', []))]).

    
jmethod('JcHttpRequestUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHttpRequestUtil', 'instance'))]).

    
jmethod('JcHttpRequestUtil', s, jnew, [],
    [ret(alloc('JcHttpRequestUtil', jinit_JcHttpRequestUtil, [], false))]).

jmethod('JcHttpRequestUtil', i, jinit_JcHttpRequestUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcHttpRequestUtil', i, jm_getLastSeparatorIndex, [l_requestPath],
    [nop,
        local(l_beginIndex, send(l_requestPath, jm_lastIndexOf, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        if(cmp(lt, l_beginIndex, 0), [
            set(l_beginIndex, send(l_requestPath, jm_lastIndexOf, [jesc("\\\\")]))], []),
        ret(l_beginIndex)]).

    
jmethod('JcHttpRequestUtil', i, jm_generateFileName, [l_requestPath],
    [nop,
        local(l_beginIndex, send(this, jm_getLastSeparatorIndex, [l_requestPath])),
        if(cmp(lt, l_beginIndex, 0), [
            ret(l_requestPath)], [
            ret(send(l_requestPath, jm_substring, [bin(i, add, l_beginIndex, 1)]))])]).

