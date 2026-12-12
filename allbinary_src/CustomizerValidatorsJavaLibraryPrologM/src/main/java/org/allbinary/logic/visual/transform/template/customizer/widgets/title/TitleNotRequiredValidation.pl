% Generated Code Do Not Modify

jclass('JcTitleNotRequiredValidation', 'JcTitleView', ['JcValidationInterface'], [f_logUtil_TitleNotRequiredValidation = null], [], 'org.allbinary.logic.visual.transform.template.customizer.widgets.title', class).

jmethod('JcTitleNotRequiredValidation', s, jclinit, [],
    [nop,
        do(scall('JcTitleView', jclinit, []))]).

    
jmethod('JcTitleNotRequiredValidation', s, jnew, [],
    [ret(alloc('JcTitleNotRequiredValidation', jinit_JcTitleNotRequiredValidation, [], false))]).

jmethod('JcTitleNotRequiredValidation', i, jinit_JcTitleNotRequiredValidation, [],
    [nop,
        do(nv(this, 'JcTitleView', jinit_JcTitleView, [])),
        set(fld(this, f_logUtil_TitleNotRequiredValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleNotRequiredValidation', s, jnew, [l_node],
    [ret(alloc('JcTitleNotRequiredValidation', jinit_JcTitleNotRequiredValidation, [l_node], false))]).

jmethod('JcTitleNotRequiredValidation', i, jinit_JcTitleNotRequiredValidation, [l_node],
    [ret(overload(this, [jinit_JcTitleNotRequiredValidation__1, jinit_JcTitleNotRequiredValidation__2], [['L:JcNode'], ['L:JcHashMap']], [l_node]))]).

jmethod('JcTitleNotRequiredValidation', i, jinit_JcTitleNotRequiredValidation__1, [l_node],
    [nop,
        do(nv(this, 'JcTitleView', jinit_JcTitleView, [l_node])),
        set(fld(this, f_logUtil_TitleNotRequiredValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleNotRequiredValidation', i, jinit_JcTitleNotRequiredValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcTitleView', jinit_JcTitleView, [l_hashMap])),
        set(fld(this, f_logUtil_TitleNotRequiredValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleNotRequiredValidation', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_TitleNotRequiredValidation), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_valid, true),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidNotRequired, [send(this, jm_getTitle, []), 0, fld(scall('JcTitleData', jm_getInstance, []), f_MAXLEN)])), [
                set(l_valid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Title: "])),
                do(send(l_stringBuffer, jm_append, [send(this, jm_getTitle, [])])),
                do(send(l_stringBuffer, jm_append, ["End: "])),
                do(send(l_stringBuffer, jm_appendboolean, [l_valid])),
                do(send(fld(this, f_logUtil_TitleNotRequiredValidation), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_TitleNotRequiredValidation), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcTitleNotRequiredValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Title is not valid."])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_TitleNotRequiredValidation), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcTitleNotRequiredValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcTitleNotRequiredValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

