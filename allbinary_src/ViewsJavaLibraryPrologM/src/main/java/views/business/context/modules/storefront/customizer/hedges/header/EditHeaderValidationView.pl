% Generated Code Do Not Modify

jclass('JcEditHeaderValidationView', 'JcTopBarView', ['JcValidationComponentInterface'], [f_logUtil_EditHeaderValidationView = null], [], 'views.business.context.modules.storefront.customizer.hedges.header', class).

jmethod('JcEditHeaderValidationView', s, jclinit, [],
    [nop,
        do(scall('JcTopBarView', jclinit, []))]).

    
jmethod('JcEditHeaderValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditHeaderValidationView', jinit_JcEditHeaderValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditHeaderValidationView', i, jinit_JcEditHeaderValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTopBarView', jinit_JcTopBarView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditHeaderValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditHeaderValidationView', i, jm_isValid, [],
    [nop,
        try([
            set(fld(this, f_heading), new('JcHeadingValidation', [send(scall('JcCustomizerUtil', jm_getInstance, []), jm_getViewDataForComponentsInObjectConfig, [send(this, jm_getTransformInfoInterface, [])])])),
            local(l_isValid, send(fld(this, f_heading), jm_isValid, [])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditHeaderValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditHeaderValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_heading), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditHeaderValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditHeaderValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditHeaderValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditHeaderValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcTopBarView', jm_getTransformInfoInterface, []))]).

