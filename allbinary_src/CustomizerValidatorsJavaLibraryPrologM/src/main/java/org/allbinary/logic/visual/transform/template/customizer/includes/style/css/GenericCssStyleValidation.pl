% Generated Code Do Not Modify

jclass('JcGenericCssStyleValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null], [], 'org.allbinary.logic.visual.transform.template.customizer.includes.style.css', class).

jmethod('JcGenericCssStyleValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcGenericCssStyleValidation', s, jnew, [],
    [ret(alloc('JcGenericCssStyleValidation', jinit_JcGenericCssStyleValidation, [], false))]).

jmethod('JcGenericCssStyleValidation', i, jinit_JcGenericCssStyleValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcGenericCssStyleValidation', s, jnew, [l_document],
    [ret(alloc('JcGenericCssStyleValidation', jinit_JcGenericCssStyleValidation, [l_document], false))]).

jmethod('JcGenericCssStyleValidation', i, jinit_JcGenericCssStyleValidation, [l_document],
    [ret(overload(this, [jinit_JcGenericCssStyleValidation__1, jinit_JcGenericCssStyleValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcGenericCssStyleValidation', i, jinit_JcGenericCssStyleValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_nodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcStylesData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcGenericCssStyleValidation', i, jinit_JcGenericCssStyleValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcGenericCssStyleValidation', i, jm_getFormData, [l_hashMap],
    [nop]).

    
jmethod('JcGenericCssStyleValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("End: "), str(l_isValid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcGenericCssStyleValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcGenericCssStyleValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcGenericCssStyleValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcGenericCssStyleValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcBodyData', jm_getInstance, []), f_NAME), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        ret(l_node)]).

