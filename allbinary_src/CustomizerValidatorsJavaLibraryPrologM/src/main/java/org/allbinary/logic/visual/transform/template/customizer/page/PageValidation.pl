% Generated Code Do Not Modify

jclass('JcPageValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_title = null], [], 'org.allbinary.logic.visual.transform.template.customizer.page', class).

jmethod('JcPageValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcPageValidation', s, jnew, [],
    [ret(alloc('JcPageValidation', jinit_JcPageValidation, [], false))]).

jmethod('JcPageValidation', i, jinit_JcPageValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_title), new('JcTitleValidation', []))]).

    
jmethod('JcPageValidation', s, jnew, [l_document],
    [ret(alloc('JcPageValidation', jinit_JcPageValidation, [l_document], false))]).

jmethod('JcPageValidation', i, jinit_JcPageValidation, [l_document],
    [ret(overload(this, [jinit_JcPageValidation__1, jinit_JcPageValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcPageValidation', i, jinit_JcPageValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_node, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcTitleData', jm_getInstance, []), f_NAME), send(l_document, jm_getElementsByTagName, [fld(scall('JcPageData', jm_getInstance, []), f_NAME)])])),
        set(fld(this, f_title), new('JcTitleValidation', [l_node]))]).

    
jmethod('JcPageValidation', i, jinit_JcPageValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcPageValidation', i, jm_getFormData, [l_hashMap],
    [nop,
        set(fld(this, f_title), new('JcTitleValidation', [l_hashMap]))]).

    
jmethod('JcPageValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["PageValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(not(send(send(fld(this, f_title), jm_isValid, []), jm_booleanValue, [])), [
                set(l_valid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("PageValidation: "), str(l_valid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcPageValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(not(send(send(fld(this, f_title), jm_isValid, []), jm_booleanValue, [])), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_title), jm_validationInfo, [])]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcPageValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcPageValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcPageValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcPageData', jm_getInstance, []), f_NAME)])),
        do(send(l_node, jm_appendChild, [send(fld(this, f_title), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

