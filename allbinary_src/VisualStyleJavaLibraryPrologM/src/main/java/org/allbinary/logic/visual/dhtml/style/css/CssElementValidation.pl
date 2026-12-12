% Generated Code Do Not Modify

jclass('JcCssElementValidation', 'JcCssElementView', ['JcValidationInterface'], [f_logUtil_CssElementValidation = null], [], 'org.allbinary.logic.visual.dhtml.style.css', class).

jmethod('JcCssElementValidation', s, jclinit, [],
    [nop,
        do(scall('JcCssElementView', jclinit, []))]).

    
jmethod('JcCssElementValidation', s, jnew, [],
    [ret(alloc('JcCssElementValidation', jinit_JcCssElementValidation, [], false))]).

jmethod('JcCssElementValidation', i, jinit_JcCssElementValidation, [],
    [nop,
        do(nv(this, 'JcCssElementView', jinit_JcCssElementView, [])),
        set(fld(this, f_logUtil_CssElementValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCssElementValidation', s, jnew, [l_node],
    [ret(alloc('JcCssElementValidation', jinit_JcCssElementValidation, [l_node], false))]).

jmethod('JcCssElementValidation', i, jinit_JcCssElementValidation, [l_node],
    [nop,
        do(nv(this, 'JcCssElementView', jinit_JcCssElementView, [l_node])),
        set(fld(this, f_logUtil_CssElementValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCssElementValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_CssElementValidation), jm_putF, ["CssElementValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_CssElementValidation), jm_putF, [cat(str("CssElementValidation: "), str(l_valid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_CssElementValidation), jm_put, ["Failed to validate data", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcCssElementValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(this, jm_getValue, [])])),
            do(send(l_stringBuffer, jm_append, [" Css Style is not valid."])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_CssElementValidation), jm_put, ["Failed to generate validation info error", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Data")])], none)]).

    
jmethod('JcCssElementValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcCssElementValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

