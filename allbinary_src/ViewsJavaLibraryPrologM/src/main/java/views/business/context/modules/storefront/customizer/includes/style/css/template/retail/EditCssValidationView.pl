% Generated Code Do Not Modify

jclass('JcEditCssValidationView', 'JcCssCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_EditCssValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.style.css.template.retail', class).

jmethod('JcEditCssValidationView', s, jclinit, [],
    [nop,
        do(scall('JcCssCustomizerView', jclinit, []))]).

    
jmethod('JcEditCssValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditCssValidationView', jinit_JcEditCssValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditCssValidationView', i, jinit_JcEditCssValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcCssCustomizerView', jinit_JcCssCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditCssValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditCssValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_document, send(scall('JcCustomizerUtil', jm_getInstance, []), jm_getViewDataForComponentsInObjectConfig, [send(this, jm_getTransformInfoInterface, [])])),
            set(fld(this, f_styleValidationInterface), new('JcEditCssStyleValidation', [l_document])),
            local(l_isValid, send(fld(this, f_styleValidationInterface), jm_isValid, [])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditCssValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditCssValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_styleValidationInterface), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditCssValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditCssValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditCssValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditCssValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcCssCustomizerView', jm_getTransformInfoInterface, []))]).

