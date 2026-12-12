% Generated Code Do Not Modify

jclass('JcEditGenericBodyValidationView', 'JcGenericBodyCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_EditGenericBodyValidationView = null], [], 'views.business.context.modules.storefront.customizer.bodies.generic', class).

jmethod('JcEditGenericBodyValidationView', s, jclinit, [],
    [nop,
        do(scall('JcGenericBodyCustomizerView', jclinit, []))]).

    
jmethod('JcEditGenericBodyValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditGenericBodyValidationView', jinit_JcEditGenericBodyValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditGenericBodyValidationView', i, jinit_JcEditGenericBodyValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGenericBodyCustomizerView', jinit_JcGenericBodyCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditGenericBodyValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditGenericBodyValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_document, send(scall('JcCustomizerUtil', jm_getInstance, []), jm_getViewDataForComponentsInObjectConfig, [send(this, jm_getTransformInfoInterface, [])])),
            set(fld(this, f_body), new('JcGenericBodyValidation', [l_document])),
            local(l_isValid, send(fld(this, f_body), jm_isValid, [])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditGenericBodyValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditGenericBodyValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_body), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditGenericBodyValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditGenericBodyValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditGenericBodyValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditGenericBodyValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcGenericBodyCustomizerView', jm_getTransformInfoInterface, []))]).

