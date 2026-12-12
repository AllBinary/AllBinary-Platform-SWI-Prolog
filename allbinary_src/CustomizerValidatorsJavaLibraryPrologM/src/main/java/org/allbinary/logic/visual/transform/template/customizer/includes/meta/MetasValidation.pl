% Generated Code Do Not Modify

jclass('JcMetasValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_storeFrontInterface = null, f_metaValidationVector = null], [], 'org.allbinary.logic.visual.transform.template.customizer.includes.meta', class).

jmethod('JcMetasValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcMetasValidation', s, jnew, [l_storeName],
    [ret(alloc('JcMetasValidation', jinit_JcMetasValidation, [l_storeName], false))]).

jmethod('JcMetasValidation', i, jinit_JcMetasValidation, [l_storeName],
    [ret(overload(this, [jinit_JcMetasValidation__1, jinit_JcMetasValidation__2], [['T'], ['L:JcDocument']], [l_storeName]))]).

jmethod('JcMetasValidation', i, jinit_JcMetasValidation__1, [l_storeName],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName])),
        set(fld(this, f_metaValidationVector), new('JcBasicArrayListD', [])),
        local(l_contentValue, cat(str(send(fld(this, f_storeFrontInterface), jm_getName, [])), str(" E-Commerce Site"))),
        local(l_keywordsMetaValidation, new('JcMetaValidation', [fld(scall('JcHtmlMetaAttributeDataFactory', jm_getInstance, []), f_NAME), "Keywords", fld(scall('JcHtmlMetaAttributeValuesData', jm_getInstance, []), f_KEYWORDS), l_contentValue])),
        local(l_abstractMetaValidation, new('JcMetaValidation', [fld(scall('JcHtmlMetaAttributeDataFactory', jm_getInstance, []), f_NAME), "Abstract", fld(scall('JcHtmlMetaAttributeValuesData', jm_getInstance, []), f_ABSTRACT), l_contentValue])),
        local(l_descriptionMetaValidation, new('JcMetaValidation', [fld(scall('JcHtmlMetaAttributeDataFactory', jm_getInstance, []), f_NAME), "Description", fld(scall('JcHtmlMetaAttributeValuesData', jm_getInstance, []), f_DESCRIPTION), l_contentValue])),
        do(send(fld(this, f_metaValidationVector), jm_add, [l_keywordsMetaValidation])),
        do(send(fld(this, f_metaValidationVector), jm_add, [l_abstractMetaValidation])),
        do(send(fld(this, f_metaValidationVector), jm_add, [l_descriptionMetaValidation]))]).

    
jmethod('JcMetasValidation', i, jinit_JcMetasValidation__2, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        throw(new('JcException', [fld(scall('JcCommonStrings', jm_getInstance, []), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcMetasValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcMetasValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcMetasValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcMetasValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcMetasValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcHtmlMetasData', jm_getInstance, []), f_NAME)])),
        local(l_metaArray, send(fld(this, f_metaValidationVector), jm_toArrayType, [newarr([send(fld(this, f_metaValidationVector), jm_size, [])], null)])),
        local(l_size, alen(l_metaArray)),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_metaValidation, idx(l_metaArray, l_i)),
            do(send(l_node, jm_appendChild, [send(l_metaValidation, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

