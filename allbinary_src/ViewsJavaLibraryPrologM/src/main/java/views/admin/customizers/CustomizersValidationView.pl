% Generated Code Do Not Modify

jclass('JcCustomizersValidationView', 'JcCustomizersView', ['JcValidationComponentInterface'], [f_logUtil_CustomizersValidationView = null], [], 'views.admin.customizers', class).

jmethod('JcCustomizersValidationView', s, jclinit, [],
    [nop,
        do(scall('JcCustomizersView', jclinit, []))]).

    
jmethod('JcCustomizersValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcCustomizersValidationView', jinit_JcCustomizersValidationView, [l_transformInfoInterface], false))]).

jmethod('JcCustomizersValidationView', i, jinit_JcCustomizersValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcCustomizersView', jinit_JcCustomizersView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_CustomizersValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcCustomizersValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(cmp(gt, send(fld(this, f_customizersVector), jm_size, []), 0), [
                ret(true)], [
                ret(false)])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_CustomizersValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcCustomizersValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            ret("No Customizers")], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_CustomizersValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcCustomizersValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcCustomizersValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcCustomizersValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcCustomizersView', jm_getTransformInfoInterface, []))]).

