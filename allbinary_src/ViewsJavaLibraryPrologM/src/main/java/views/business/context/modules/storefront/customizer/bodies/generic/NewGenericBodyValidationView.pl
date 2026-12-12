% Generated Code Do Not Modify

jclass('JcNewGenericBodyValidationView', 'JcGenericBodyCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_NewGenericBodyValidationView = null], [], 'views.business.context.modules.storefront.customizer.bodies.generic', class).

jmethod('JcNewGenericBodyValidationView', s, jclinit, [],
    [nop,
        do(scall('JcGenericBodyCustomizerView', jclinit, []))]).

    
jmethod('JcNewGenericBodyValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewGenericBodyValidationView', jinit_JcNewGenericBodyValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewGenericBodyValidationView', i, jinit_JcNewGenericBodyValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGenericBodyCustomizerView', jinit_JcGenericBodyCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewGenericBodyValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_body), new('JcGenericBodyValidation', []))]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_isValid, [],
    [nop,
        try([
            block([
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), fld(this, f_body)]))]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewGenericBodyValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_body), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewGenericBodyValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcNewGenericBodyValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcGenericBodyCustomizerView', jm_getTransformInfoInterface, []))]).

