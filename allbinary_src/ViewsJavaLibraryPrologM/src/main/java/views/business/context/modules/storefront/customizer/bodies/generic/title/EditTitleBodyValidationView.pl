% Generated Code Do Not Modify

jclass('JcEditTitleBodyValidationView', 'JcTitleBodyCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_EditTitleBodyValidationView = null], [], 'views.business.context.modules.storefront.customizer.bodies.generic.title', class).

jmethod('JcEditTitleBodyValidationView', s, jclinit, [],
    [nop,
        do(scall('JcTitleBodyCustomizerView', jclinit, []))]).

    
jmethod('JcEditTitleBodyValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditTitleBodyValidationView', jinit_JcEditTitleBodyValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditTitleBodyValidationView', i, jinit_JcEditTitleBodyValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTitleBodyCustomizerView', jinit_JcTitleBodyCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditTitleBodyValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditTitleBodyValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_document, send(scall('JcCustomizerUtil', jm_getInstance, []), jm_getViewDataForComponentsInObjectConfig, [send(this, jm_getTransformInfoInterface, [])])),
            set(fld(this, f_titleBody), new('JcTitleBodyValidation', [l_document])),
            local(l_isValid, send(fld(this, f_titleBody), jm_isValid, [])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditTitleBodyValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditTitleBodyValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_titleBody), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditTitleBodyValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditTitleBodyValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditTitleBodyValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditTitleBodyValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcTitleBodyCustomizerView', jm_getTransformInfoInterface, []))]).

