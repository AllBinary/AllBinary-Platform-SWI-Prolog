% Generated Code Do Not Modify

jclass('JcEditGlobalsValidationView', 'JcGlobalsView', ['JcValidationComponentInterface'], [f_logUtil_EditGlobalsValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.globals', class).

jmethod('JcEditGlobalsValidationView', s, jclinit, [],
    [nop,
        do(scall('JcGlobalsView', jclinit, []))]).

    
jmethod('JcEditGlobalsValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditGlobalsValidationView', jinit_JcEditGlobalsValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditGlobalsValidationView', i, jinit_JcEditGlobalsValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGlobalsView', jinit_JcGlobalsView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditGlobalsValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditGlobalsValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditGlobalsValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditGlobalsValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditGlobalsValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditGlobalsValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditGlobalsValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditGlobalsValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcGlobalsView', jm_getTransformInfoInterface, []))]).

