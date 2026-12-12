% Generated Code Do Not Modify

jclass('JcFontFamilyValidation', 'JcFontFamilyView', ['JcValidationInterface'], [f_logUtil = null], [], 'org.allbinary.logic.visual.dhtml.style.css.property.font', class).

jmethod('JcFontFamilyValidation', s, jclinit, [],
    [nop,
        do(scall('JcFontFamilyView', jclinit, []))]).

    
jmethod('JcFontFamilyValidation', s, jnew, [],
    [ret(alloc('JcFontFamilyValidation', jinit_JcFontFamilyValidation, [], false))]).

jmethod('JcFontFamilyValidation', i, jinit_JcFontFamilyValidation, [],
    [nop,
        do(nv(this, 'JcFontFamilyView', jinit_JcFontFamilyView, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcFontFamilyValidation', s, jnew, [l_node],
    [ret(alloc('JcFontFamilyValidation', jinit_JcFontFamilyValidation, [l_node], false))]).

jmethod('JcFontFamilyValidation', i, jinit_JcFontFamilyValidation, [l_node],
    [nop,
        do(nv(this, 'JcFontFamilyView', jinit_JcFontFamilyView, [l_node])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcFontFamilyValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["FontFamilyValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("CssValidation: "), str(l_valid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate data", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcFontFamilyValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Css Font Family Property Validation Error"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation info error", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Data")])], none)]).

    
jmethod('JcFontFamilyValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcFontFamilyValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

