% Generated Code Do Not Modify

jclass('JcRequestParams', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_map = null, f_KEY = null, f_VALUE = null], [], 'org.allbinary.logic.communication.http.request', class).

jmethod('JcRequestParams', s, jclinit, [],
    [nop]).

    
jmethod('JcRequestParams', s, jnew, [],
    [ret(alloc('JcRequestParams', jinit_JcRequestParams, [], false))]).

jmethod('JcRequestParams', i, jinit_JcRequestParams, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_KEY), "Key: "),
        set(fld(this, f_VALUE), " Value: "),
        do(send(fld(this, f_logUtil), jm_putF, ["New RequestParams Size: 0", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcRequestParams', s, jnew, [l_request],
    [ret(alloc('JcRequestParams', jinit_JcRequestParams, [l_request], false))]).

jmethod('JcRequestParams', i, jinit_JcRequestParams, [l_request],
    [ret(overload(this, [jinit_JcRequestParams__1, jinit_JcRequestParams__2], [['L:JcHttpServletRequest'], ['L:JcPageContext']], [l_request]))]).

jmethod('JcRequestParams', i, jinit_JcRequestParams__1, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_KEY), "Key: "),
        set(fld(this, f_VALUE), " Value: "),
        set(fld(this, f_map), send(l_request, jm_getParameterMap, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("RequestParams Size: "), str(send(send(send(this, jm_getMap, []), jm_keySet, []), jm_size, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcRequestParams', i, jinit_JcRequestParams__2, [l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_KEY), "Key: "),
        set(fld(this, f_VALUE), " Value: "),
        set(fld(this, f_map), send(send(l_pageContext, jm_getRequest, []), jm_getParameterMap, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Request Params Size: "), str(send(send(send(this, jm_getMap, []), jm_keySet, []), jm_size, []))), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcRequestParams', i, jm_setMap, [l_map],
    [nop,
        set(fld(this, f_map), l_map)]).

    
jmethod('JcRequestParams', i, jm_getMap, [],
    [nop,
        ret(fld(this, f_map))]).

    
jmethod('JcRequestParams', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_node, send(l_document, jm_createElement, [sf('JcRequestData', 'REQUEST')])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            local(l_keys, send(fld(this, f_map), jm_keySet, [])),
            local(l_keyArray, send(l_keys, jm_toArray, [])),
            local(l_size, alen(l_keyArray)),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_key, idx(l_keyArray, l_i)),
                local(l_values, send(fld(this, f_map), jm_get, [l_key])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_KEY)])),
                do(send(l_stringBuffer, jm_append, [l_key])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_VALUE)])),
                do(send(l_stringBuffer, jm_append, [idx(l_values, 0)])),
                do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "toXmlNode(document)"])),
                do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcRequestData', 'PARAMETER'), rt(newString, [l_key]), rt(newString, [idx(l_values, 0)])])]))]),
            ret(l_node)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode(document)", l_e])),
            ret(null)])], none)]).

    
jmethod('JcRequestParams', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_keys, send(fld(this, f_map), jm_keySet, [])),
        local(l_keyArray, send(l_keys, jm_toArray, [])),
        local(l_size, alen(l_keyArray)),
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_key, idx(l_keyArray, l_i)),
            local(l_values, send(fld(this, f_map), jm_get, [l_key])),
            do(send(l_hashMap, jm_put, [rt(newString, [l_key]), rt(newString, [idx(l_values, 0)])]))]),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, ["RequestParams: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_map), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [jesc("\\ntoHashMap: ")])),
        do(send(l_stringBuffer, jm_append, [send(l_hashMap, jm_toString, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "toHashMap()"])),
        ret(l_hashMap)]).

