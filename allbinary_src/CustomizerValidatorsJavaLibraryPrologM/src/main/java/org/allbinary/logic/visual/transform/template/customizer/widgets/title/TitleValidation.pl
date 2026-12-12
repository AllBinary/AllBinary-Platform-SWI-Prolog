% Generated Code Do Not Modify

jclass('JcTitleValidation', 'JcTitleView', ['JcValidationInterface'], [f_logUtil_TitleValidation = null], [], 'org.allbinary.logic.visual.transform.template.customizer.widgets.title', class).

jmethod('JcTitleValidation', s, jclinit, [],
    [nop,
        do(scall('JcTitleView', jclinit, []))]).

    
jmethod('JcTitleValidation', s, jnew, [],
    [ret(alloc('JcTitleValidation', jinit_JcTitleValidation, [], false))]).

jmethod('JcTitleValidation', i, jinit_JcTitleValidation, [],
    [nop,
        do(nv(this, 'JcTitleView', jinit_JcTitleView, [])),
        set(fld(this, f_logUtil_TitleValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleValidation', s, jnew, [l_node],
    [ret(alloc('JcTitleValidation', jinit_JcTitleValidation, [l_node], false))]).

jmethod('JcTitleValidation', i, jinit_JcTitleValidation, [l_node],
    [ret(overload(this, [jinit_JcTitleValidation__1, jinit_JcTitleValidation__2], [['L:JcNode'], ['L:JcHashMap']], [l_node]))]).

jmethod('JcTitleValidation', i, jinit_JcTitleValidation__1, [l_node],
    [nop,
        do(nv(this, 'JcTitleView', jinit_JcTitleView, [l_node])),
        set(fld(this, f_logUtil_TitleValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleValidation', i, jinit_JcTitleValidation__2, [l_hashMap],
    [nop,
        do(nv(this, 'JcTitleView', jinit_JcTitleView, [l_hashMap])),
        set(fld(this, f_logUtil_TitleValidation), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcTitleValidation', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_TitleValidation), jm_putF, ["TitleValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_valid, true),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [send(this, jm_getTitle, []), 1, fld(scall('JcTitleData', jm_getInstance, []), f_MAXLEN)])), [
                set(l_valid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_TitleValidation), jm_putF, [cat(str("TitleValidation: "), str(l_valid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_TitleValidation), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcTitleValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Title is not valid."])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_TitleValidation), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcTitleValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcTitleValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

