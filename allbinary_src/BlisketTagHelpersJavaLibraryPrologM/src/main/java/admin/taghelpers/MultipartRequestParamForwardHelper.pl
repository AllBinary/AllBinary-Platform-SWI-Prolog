% Generated Code Do Not Modify

jclass('JcMultipartRequestParamForwardHelper', 'JObject', [], [f_logUtil = null, f_pageContext = null, f_requestMapInterface = null, f_page = null, f_command = null, f_paramVector = null], [], 'admin.taghelpers', class).

jmethod('JcMultipartRequestParamForwardHelper', s, jclinit, [],
    [nop]).

    
jmethod('JcMultipartRequestParamForwardHelper', s, jnew, [l_parentHelperTag, l_page, l_command, l_paramVector, l_pageContext],
    [ret(alloc('JcMultipartRequestParamForwardHelper', jinit_JcMultipartRequestParamForwardHelper, [l_parentHelperTag, l_page, l_command, l_paramVector, l_pageContext], false))]).

jmethod('JcMultipartRequestParamForwardHelper', i, jinit_JcMultipartRequestParamForwardHelper, [l_parentHelperTag, l_page, l_command, l_paramVector, l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_page), l_page),
        set(fld(this, f_command), l_command),
        set(fld(this, f_paramVector), l_paramVector),
        set(fld(this, f_requestMapInterface), send(scall('JcInventoryItemViewParentTagHelper', jm_getInstance, []), jm_getRequestMapInterface, [l_parentHelperTag]))]).

    
jmethod('JcMultipartRequestParamForwardHelper', i, jm_forward, [],
    [nop,
        try([
            if(send(this, jm_shouldForward, []), [
                local(l_params, send(this, jm_getParams, [])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, [fld(this, f_page)])),
                do(send(l_stringBuffer, jm_append, [l_params])),
                do(send(fld(this, f_pageContext), jm_forward, [send(l_stringBuffer, jm_toString, [])]))], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "forward()", l_e]))], [])])], none)]).

    
jmethod('JcMultipartRequestParamForwardHelper', i, jm_getParams, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_AMP, fld(l_commonSeps, f_AMPERSAND)),
        local(l_QUESTION, fld(l_commonSeps, f_QUESTION)),
        local(l_EQUALS, fld(l_commonSeps, f_EQUALS)),
        local(l_hashMap, send(fld(this, f_requestMapInterface), jm_getRequestHashMap, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_size, send(fld(this, f_paramVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_key, send(fld(this, f_paramVector), jm_get, [l_index])),
            local(l_value, send(l_hashMap, jm_get, [l_key])),
            if(ne(l_index, 0), [
                do(send(l_stringBuffer, jm_append, [l_AMP]))], [
                do(send(l_stringBuffer, jm_append, [l_QUESTION]))]),
            do(send(l_stringBuffer, jm_append, [l_key])),
            do(send(l_stringBuffer, jm_append, [l_EQUALS])),
            do(send(l_stringBuffer, jm_append, [l_value]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcMultipartRequestParamForwardHelper', i, jm_shouldForward, [],
    [nop,
        local(l_hashMap, send(fld(this, f_requestMapInterface), jm_getRequestHashMap, [])),
        local(l_requestCommand, send(l_hashMap, jm_get, [sf('JcGLOBALS2', 'ADMINCOMMAND')])),
        if(or(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_command)]), and(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [l_requestCommand])), eq(send(fld(this, f_command), jm_compareTo, [l_requestCommand]), 0))), [
            ret(true)], []),
        ret(false)]).

