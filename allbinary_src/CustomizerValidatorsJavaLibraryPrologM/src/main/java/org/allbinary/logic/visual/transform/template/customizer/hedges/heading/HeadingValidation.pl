% Generated Code Do Not Modify

jclass('JcHeadingValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_title = null, f_logo = null], [], 'org.allbinary.logic.visual.transform.template.customizer.hedges.heading', class).

jmethod('JcHeadingValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcHeadingValidation', s, jnew, [],
    [ret(alloc('JcHeadingValidation', jinit_JcHeadingValidation, [], false))]).

jmethod('JcHeadingValidation', i, jinit_JcHeadingValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_title), new('JcTitleValidation', [])),
        set(fld(this, f_logo), new('JcLogoValidation', []))]).

    
jmethod('JcHeadingValidation', s, jnew, [l_document],
    [ret(alloc('JcHeadingValidation', jinit_JcHeadingValidation, [l_document], false))]).

jmethod('JcHeadingValidation', i, jinit_JcHeadingValidation, [l_document],
    [ret(overload(this, [jinit_JcHeadingValidation__1, jinit_JcHeadingValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcHeadingValidation', i, jinit_JcHeadingValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_headingNodeList, send(l_document, jm_getElementsByTagName, [sf('JcHeadingData', 'NAME')])),
        local(l_titleNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcTitleData', jm_getInstance, []), f_NAME), send(send(l_headingNodeList, jm_item, [0]), jm_getChildNodes, [])])),
        local(l_logoNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcLogoData', jm_getInstance, []), f_NAME), send(send(l_headingNodeList, jm_item, [0]), jm_getChildNodes, [])])),
        set(fld(this, f_title), new('JcTitleValidation', [l_titleNode])),
        set(fld(this, f_logo), new('JcLogoValidation', [l_logoNode]))]).

    
jmethod('JcHeadingValidation', i, jinit_JcHeadingValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcHeadingValidation', i, jm_getFormData, [l_hashMap],
    [nop,
        set(fld(this, f_title), new('JcTitleValidation', [l_hashMap])),
        set(fld(this, f_logo), new('JcLogoValidation', [l_hashMap]))]).

    
jmethod('JcHeadingValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            local(l_titleValid, true),
            local(l_logoValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(not(send(send(fld(this, f_title), jm_isValid, []), jm_booleanValue, [])), [
                set(l_titleValid, false)], []),
            if(not(send(send(fld(this, f_logo), jm_isValid, []), jm_booleanValue, [])), [
                set(l_logoValid, false)], [
                do(send(fld(this, f_logo), jm_processLogoFile, []))]),
            if(and(not(send(l_titleValid, jm_booleanValue, [])), not(send(l_logoValid, jm_booleanValue, []))), [
                set(l_valid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("HeadingValidation: "), str(l_valid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcHeadingValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_valid, true),
            local(l_titleValid, true),
            local(l_logoValid, true),
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(not(send(send(fld(this, f_title), jm_isValid, []), jm_booleanValue, [])), [
                set(l_titleValid, false)], []),
            if(not(send(send(fld(this, f_logo), jm_isValid, []), jm_booleanValue, [])), [
                set(l_logoValid, false)], []),
            if(and(not(send(l_titleValid, jm_booleanValue, [])), not(send(l_logoValid, jm_booleanValue, []))), [
                set(l_valid, false)], []),
            if(not(send(l_valid, jm_booleanValue, [])), [
                do(send(l_stringBuffer, jm_append, ["Include a title and/or logo for the header."]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcHeadingValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcHeadingValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcHeadingValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcHeadingData', 'NAME')])),
        do(send(l_node, jm_appendChild, [send(fld(this, f_logo), jm_toXmlNode, [l_document])])),
        do(send(l_node, jm_appendChild, [send(fld(this, f_title), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

