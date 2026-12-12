% Generated Code Do Not Modify

jclass('JcGenericBodyValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_body = null], [], 'org.allbinary.logic.visual.transform.template.customizer.bodies', class).

jmethod('JcGenericBodyValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcGenericBodyValidation', s, jnew, [],
    [ret(alloc('JcGenericBodyValidation', jinit_JcGenericBodyValidation, [], false))]).

jmethod('JcGenericBodyValidation', i, jinit_JcGenericBodyValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_body), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcGenericBodyValidation', s, jnew, [l_document],
    [ret(alloc('JcGenericBodyValidation', jinit_JcGenericBodyValidation, [l_document], false))]).

jmethod('JcGenericBodyValidation', i, jinit_JcGenericBodyValidation, [l_document],
    [ret(overload(this, [jinit_JcGenericBodyValidation__1, jinit_JcGenericBodyValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcGenericBodyValidation', i, jinit_JcGenericBodyValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_nodeList, send(l_document, jm_getElementsByTagName, [fld(scall('JcBodyData', jm_getInstance, []), f_NAME)])),
        for([local(l_index, 0)], cmp(lt, l_index, send(l_nodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
            local(l_aBodyNode, send(l_nodeList, jm_item, [l_index])),
            local(l_aBodyValueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_aBodyNode, jm_getChildNodes, [])])),
            set(fld(this, f_body), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_aBodyValueNode]))])]).

    
jmethod('JcGenericBodyValidation', i, jinit_JcGenericBodyValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcGenericBodyValidation', i, jm_getFormData, [l_hashMap],
    [nop,
        set(fld(this, f_body), send(l_hashMap, jm_get, [fld(scall('JcBodyData', jm_getInstance, []), f_NAME)]))]).

    
jmethod('JcGenericBodyValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidNotRequired, [fld(this, f_body), fld(scall('JcBodyData', jm_getInstance, []), f_MIN), sf('JcAbSqlData', 'MAXBLOB')])), [
                set(l_isValid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("BodyValidation: "), str(l_isValid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcGenericBodyValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            block([
                do(send(l_stringBuffer, jm_append, ["Error: Data submitted is < "])),
                do(send(l_stringBuffer, jm_appendint, [fld(scall('JcBodyData', jm_getInstance, []), f_MIN)])),
                do(send(l_stringBuffer, jm_append, [" or > "])),
                do(send(l_stringBuffer, jm_appendint, [sf('JcAbSqlData', 'MAXBLOB')]))]),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcGenericBodyValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcGenericBodyValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcGenericBodyValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcBodyData', jm_getInstance, []), f_NAME), fld(this, f_body)])),
        ret(l_node)]).

