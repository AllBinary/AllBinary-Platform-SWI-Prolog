% Generated Code Do Not Modify

jclass('JcInsertThemeValidationView', 'JcThemeCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_InsertThemeValidationView = null, f_requestHashMap = null], [], 'views.business.context.modules.storefront.customizer.includes.style.theme', class).

jmethod('JcInsertThemeValidationView', s, jclinit, [],
    [nop,
        do(scall('JcThemeCustomizerView', jclinit, []))]).

    
jmethod('JcInsertThemeValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertThemeValidationView', jinit_JcInsertThemeValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertThemeValidationView', i, jinit_JcInsertThemeValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcThemeCustomizerView', jinit_JcThemeCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertThemeValidationView), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_InsertThemeValidationView), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, "started"]))], []),
        set(fld(this, f_requestHashMap), send(new('JcNameSpaceRequestParams', [send(this, jm_getPageContext, [])]), jm_toHashMap, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            do(send(fld(this, f_logUtil_InsertThemeValidationView), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, "begin loading theme"]))], [])]).

    
jmethod('JcInsertThemeValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertThemeValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertThemeValidationView), jm_putF, ["Started Validation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_themeValidation, new('JcThemeValidation', [send(this, jm_getTransformInfoInterface, []), fld(this, f_requestHashMap)])),
            if(eq(send(l_themeValidation, jm_isValid, []), false), [
                set(l_isValid, false)], []),
            set(fld(this, f_validationInterface), send(l_themeValidation, jm_getCssStyleValidation, [])),
            set(l_isValid, send(fld(this, f_validationInterface), jm_isValid, [])),
            if(eq(l_isValid, true), [
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), fld(this, f_validationInterface)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertThemeValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertThemeValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertThemeValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertThemeValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertThemeValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertThemeValidationView', i, jm_view, [],
    [nop,
        try([
            ret(send(scall('JcStoreCustomizerComponentUtil', jm_getInstance, []), jm_generate, [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_InsertThemeValidationView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInsertThemeValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcThemeCustomizerView', jm_getTransformInfoInterface, []))]).

