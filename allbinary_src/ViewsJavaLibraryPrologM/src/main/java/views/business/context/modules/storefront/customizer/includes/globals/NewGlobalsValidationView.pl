% Generated Code Do Not Modify

jclass('JcNewGlobalsValidationView', 'JcGlobalsView', ['JcValidationComponentInterface'], [f_logUtil_NewGlobalsValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.globals', class).

jmethod('JcNewGlobalsValidationView', s, jclinit, [],
    [nop,
        do(scall('JcGlobalsView', jclinit, []))]).

    
jmethod('JcNewGlobalsValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcNewGlobalsValidationView', jinit_JcNewGlobalsValidationView, [l_transformInfoInterface], false))]).

jmethod('JcNewGlobalsValidationView', i, jinit_JcNewGlobalsValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGlobalsView', jinit_JcGlobalsView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_NewGlobalsValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcNewGlobalsValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewGlobalsValidationView', i, jm_isValid, [],
    [nop,
        try([
            block([
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), this]))]),
            ret(true)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewGlobalsValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcNewGlobalsValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_NewGlobalsValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcNewGlobalsValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcNewGlobalsValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcNewGlobalsValidationView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcNewGlobalsValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcGlobalsView', jm_getTransformInfoInterface, []))]).

