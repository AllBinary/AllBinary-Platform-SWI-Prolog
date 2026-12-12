% Generated Code Do Not Modify

jclass('JcNewHeaderValidationView', 'JcTopBarView', ['JcValidationComponentInterface'], [f_logUtil_NewHeaderValidationView = null], [], 'views.business.context.modules.storefront.customizer.hedges.header', class).

jmethod('JcNewHeaderValidationView', s, jclinit, [],
    [nop,
        do(scall('JcTopBarView', jclinit, []))]).

    
jmethod('JcNewHeaderValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewHeaderValidationView', jinit_JcNewHeaderValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewHeaderValidationView', i, jinit_JcNewHeaderValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTopBarView', jinit_JcTopBarView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewHeaderValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_heading), new('JcHeadingValidation', []))]).

    
jmethod('JcNewHeaderValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewHeaderValidationView', i, jm_isValid, [],
    [nop,
        try([
            do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), this])),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewHeaderValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewHeaderValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_heading), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewHeaderValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewHeaderValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewHeaderValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewHeaderValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcTopBarView', jm_getTransformInfoInterface, []))]).

