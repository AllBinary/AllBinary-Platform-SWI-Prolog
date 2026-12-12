% Generated Code Do Not Modify

jclass('JcMetaValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_label = null, f_name = null, f_httpEquiv = null, f_content = null], [], 'org.allbinary.logic.visual.transform.template.customizer.includes.meta', class).

jmethod('JcMetaValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcMetaValidation', s, jnew, [l_htmlMetaAttributeData, l_label, l_attributeValue, l_contentValue],
    [ret(alloc('JcMetaValidation', jinit_JcMetaValidation, [l_htmlMetaAttributeData, l_label, l_attributeValue, l_contentValue], false))]).

jmethod('JcMetaValidation', i, jinit_JcMetaValidation, [l_htmlMetaAttributeData, l_label, l_attributeValue, l_contentValue],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_label), l_label),
        if(send(l_htmlMetaAttributeData, jm_equals, [fld(scall('JcHtmlMetaAttributeDataFactory', jm_getInstance, []), f_HTTP_EQUIV)]), [
            set(fld(this, f_httpEquiv), l_attributeValue)], [
            if(send(l_htmlMetaAttributeData, jm_equals, [fld(scall('JcHtmlMetaAttributeDataFactory', jm_getInstance, []), f_NAME)]), [
            set(fld(this, f_name), l_attributeValue)], [])]),
        set(fld(this, f_content), l_contentValue)]).

    
jmethod('JcMetaValidation', s, jnew, [l_document],
    [ret(alloc('JcMetaValidation', jinit_JcMetaValidation, [l_document], false))]).

jmethod('JcMetaValidation', i, jinit_JcMetaValidation, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcMetaValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcMetaValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcMetaValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcMetaValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcMetaValidation', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_htmlMetaAttributeDataFactory, scall('JcHtmlMetaAttributeDataFactory', jm_getInstance, [])),
        do(send(l_hashMap, jm_put, [send(fld(scall('JcHtmlMetaData', jm_getInstance, []), f_LABEL), jm_toString, []), fld(this, f_label)])),
        do(send(l_hashMap, jm_put, [send(fld(l_htmlMetaAttributeDataFactory, f_NAME), jm_toString, []), fld(this, f_name)])),
        do(send(l_hashMap, jm_put, [send(fld(l_htmlMetaAttributeDataFactory, f_HTTP_EQUIV), jm_toString, []), fld(this, f_httpEquiv)])),
        do(send(l_hashMap, jm_put, [send(fld(l_htmlMetaAttributeDataFactory, f_CONTENT), jm_toString, []), fld(this, f_content)])),
        ret(l_hashMap)]).

    
jmethod('JcMetaValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, send(fld(scall('JcHtmlMetaData', jm_getInstance, []), f_NAME), jm_toString, []), send(this, jm_toHashMap, [])])),
        ret(l_node)]).

