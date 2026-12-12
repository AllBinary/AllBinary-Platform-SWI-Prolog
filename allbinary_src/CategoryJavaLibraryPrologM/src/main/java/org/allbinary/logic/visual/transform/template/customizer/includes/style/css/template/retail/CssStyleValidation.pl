% Generated Code Do Not Modify

jclass('JcCssStyleValidation', 'JcValidation', ['JcDomNodeInterface'], [f_logUtil = null, f_cssStyleElementVector = null], [], 'org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail', class).

jmethod('JcCssStyleValidation', s, jclinit, [],
    [nop,
        do(scall('JcValidation', jclinit, []))]).

    
jmethod('JcCssStyleValidation', s, jnew, [],
    [ret(alloc('JcCssStyleValidation', jinit_JcCssStyleValidation, [], false))]).

jmethod('JcCssStyleValidation', i, jinit_JcCssStyleValidation, [],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_cssStyleElementVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcCssStyleValidation', s, jnew, [l_document],
    [ret(alloc('JcCssStyleValidation', jinit_JcCssStyleValidation, [l_document], false))]).

jmethod('JcCssStyleValidation', i, jinit_JcCssStyleValidation, [l_document],
    [ret(overload(this, [jinit_JcCssStyleValidation__1, jinit_JcCssStyleValidation__2], [['L:JcDocument'], ['L:JcHashMap']], [l_document]))]).

jmethod('JcCssStyleValidation', i, jinit_JcCssStyleValidation__1, [l_document],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_cssStyleElementVector), send(scall('JcStylesValidationFactory', jm_getInstance, []), jm_getInstance, [l_document]))]).

    
jmethod('JcCssStyleValidation', i, jinit_JcCssStyleValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcValidation', jinit_JcValidation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_cssStyleElementVector), scall('JcStylesValidationFactory', jm_getInstance, [l_hashMap]))]).

    
jmethod('JcCssStyleValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_size, send(fld(this, f_cssStyleElementVector), jm_size, [])),
            for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
                local(l_styleValidationInterface, send(fld(this, f_cssStyleElementVector), jm_get, [l_i])),
                if(not(send(send(l_styleValidationInterface, jm_isValid, []), jm_booleanValue, [])), [
                    set(l_isValid, false)], [])]),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("End: "), str(l_isValid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcCssStyleValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcCssStyleValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcCssStyleValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        if(any([and(ne(l_document, null), not(inst(l_document, 'JcDocument')))]), [ret(sup(this, 'JcValidation', jm_toValidationInfoNode, [l_document]))], []),
        ret(null)]).

    
jmethod('JcCssStyleValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcStylesData', jm_getInstance, []), f_NAME)])),
        local(l_styleNode, send(l_document, jm_createElement, [fld(scall('JcStyleData', jm_getInstance, []), f_NAME)])),
        do(send(l_node, jm_appendChild, [l_styleNode])),
        local(l_size, send(fld(this, f_cssStyleElementVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_styleDomNodeInterface, send(fld(this, f_cssStyleElementVector), jm_get, [l_i])),
            do(send(l_styleNode, jm_appendChild, [send(l_styleDomNodeInterface, jm_toXmlNode, [l_document])]))]),
        ret(l_node)]).

