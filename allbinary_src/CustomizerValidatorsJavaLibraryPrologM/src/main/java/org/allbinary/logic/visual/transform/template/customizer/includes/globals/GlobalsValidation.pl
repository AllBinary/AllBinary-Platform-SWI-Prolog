% Generated Code Do Not Modify

jclass('JcGlobalsValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_storeFrontInterface = null], [], 'org.allbinary.logic.visual.transform.template.customizer.includes.globals', class).

jmethod('JcGlobalsValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcGlobalsValidation', s, jnew, [l_storeName],
    [ret(alloc('JcGlobalsValidation', jinit_JcGlobalsValidation, [l_storeName], false))]).

jmethod('JcGlobalsValidation', i, jinit_JcGlobalsValidation, [l_storeName],
    [ret(overload(this, [jinit_JcGlobalsValidation__1, jinit_JcGlobalsValidation__2], [['T'], ['L:JcDocument']], [l_storeName]))]).

jmethod('JcGlobalsValidation', i, jinit_JcGlobalsValidation__1, [l_storeName],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName]))]).

    
jmethod('JcGlobalsValidation', i, jinit_JcGlobalsValidation__2, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcGlobalsValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcGlobalsValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcGlobalsValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcGlobalsValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcGlobalsValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [sf('JcGlobalsData', 'NAME')])),
        do(send(l_node, jm_appendChild, [send(new('JcStoreFrontView', [fld(this, f_storeFrontInterface)]), jm_toXmlNode, [l_document])])),
        ret(l_node)]).

