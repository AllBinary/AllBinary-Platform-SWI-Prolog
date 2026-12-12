% Generated Code Do Not Modify

jclass('JcBasicWorkFlow', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_workFlowDoc = null, f_workFlowName = null, f_storeName = null], [], 'org.allbinary.logic.control.workflow.request', class).

jmethod('JcBasicWorkFlow', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicWorkFlow', s, jnew, [],
    [ret(alloc('JcBasicWorkFlow', jinit_JcBasicWorkFlow, [], false))]).

jmethod('JcBasicWorkFlow', i, jinit_JcBasicWorkFlow, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_workFlowName), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_workFlowDoc), scall('JcDomDocumentHelper', jm_create, [])),
        local(l_workFlowNode, send(fld(this, f_workFlowDoc), jm_createElement, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_WORKFLOW)])),
        do(send(fld(this, f_workFlowDoc), jm_appendChild, [l_workFlowNode]))]).

    
jmethod('JcBasicWorkFlow', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBasicWorkFlow', jinit_JcBasicWorkFlow, [l_hashMap, l_pageContext], false))]).

jmethod('JcBasicWorkFlow', i, jinit_JcBasicWorkFlow, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        local(l_weblisketSession, new('JcWeblisketSession', [l_hashMap, l_pageContext])),
        set(fld(this, f_storeName), send(l_weblisketSession, jm_getStoreName, [])),
        local(l_requestHashMap, send(new('JcRequestParams', [l_pageContext]), jm_toHashMap, [])),
        set(fld(this, f_workFlowName), send(l_requestHashMap, jm_get, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_workFlowDoc), scall('JcDomDocumentHelper', jm_create, [send(l_requestHashMap, jm_get, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_DATA)])]))]).

    
jmethod('JcBasicWorkFlow', s, jnew, [l_hashMap],
    [ret(alloc('JcBasicWorkFlow', jinit_JcBasicWorkFlow, [l_hashMap], false))]).

jmethod('JcBasicWorkFlow', i, jinit_JcBasicWorkFlow, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_workFlowName), send(l_hashMap, jm_get, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_storeName), send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        set(fld(this, f_workFlowDoc), scall('JcDomDocumentHelper', jm_create, [send(l_hashMap, jm_get, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_DATA)])]))]).

    
jmethod('JcBasicWorkFlow', i, jm_getName, [],
    [nop,
        ret(fld(this, f_workFlowName))]).

    
jmethod('JcBasicWorkFlow', i, jm_getStoreName, [],
    [nop,
        ret(fld(this, f_storeName))]).

    
jmethod('JcBasicWorkFlow', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcBasicWorkFlow', i, jm_toVector, [],
    [nop,
        local(l_values, new('JcBasicArrayListD', [])),
        do(send(l_values, jm_add, [fld(this, f_workFlowName)])),
        do(send(l_values, jm_add, [fld(this, f_storeName)])),
        do(send(l_values, jm_add, [scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_workFlowDoc)])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_values, jm_add, [l_time])),
        do(send(l_values, jm_add, [l_time])),
        ret(l_values)]).

    
jmethod('JcBasicWorkFlow', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_NAME), fld(this, f_workFlowName)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), fld(this, f_storeName)])),
        do(send(l_hashMap, jm_put, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_DATA), scall('JcXmlDocumentHelper', jm_toString, [fld(this, f_workFlowDoc)])])),
        local(l_calendar, scall('JcCalendar', jm_getInstance, [])),
        local(l_time, rt(newString, [send(send(l_calendar, jm_getTimeInMillis, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), l_time])),
        ret(l_hashMap)]).

    
jmethod('JcBasicWorkFlow', i, jm_toXmlNode, [l_document],
    [nop,
        try([
            local(l_hashMap, send(this, jm_toHashMap, [])),
            local(l_keySet, send(l_hashMap, jm_keySet, [])),
            local(l_node, send(l_document, jm_createElement, [fld(scall('JcWorkFlowData', jm_getInstance, []), f_WORKFLOW)])),
            local(l_nameArray, send(l_keySet, jm_toArray, [])),
            local(l_size, alen(l_nameArray)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_name, idx(l_nameArray, l_index)),
                local(l_value, send(l_hashMap, jm_get, [l_name])),
                do(send(l_node, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, l_name, l_value])]))]),
            ret(l_node)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlNode()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcBasicWorkFlow', i, jm_toXmlDoc, [],
    [nop,
        try([
            ret(fld(this, f_workFlowDoc))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "toXmlDoc()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcBasicWorkFlow', i, jm_isValid, [],
    [nop,
        try([
            local(l_returnBoolean, true),
            if(eq(fld(this, f_workFlowName), null), [
                set(l_returnBoolean, false)], []),
            ret(l_returnBoolean)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcBasicWorkFlow', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(fld(this, f_workFlowName), null), [
                do(send(l_stringBuffer, jm_append, ["No WorkFlow name specified."]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcBasicWorkFlow', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcBasicWorkFlow', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

