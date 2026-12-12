% Generated Code Do Not Modify

jclass('JcUpdateValidationStoreFrontView', 'JcStoreFrontComponent', ['JcValidationComponentInterface'], [f_logUtil_UpdateValidationStoreFrontView = null], [], 'views.admin.storefront', class).

jmethod('JcUpdateValidationStoreFrontView', s, jclinit, [],
    [nop,
        do(scall('JcStoreFrontComponent', jclinit, []))]).

    
jmethod('JcUpdateValidationStoreFrontView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcUpdateValidationStoreFrontView', jinit_JcUpdateValidationStoreFrontView, [l_transformInfoInterface], false))]).

jmethod('JcUpdateValidationStoreFrontView', i, jinit_JcUpdateValidationStoreFrontView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcStoreFrontComponent', jinit_JcStoreFrontComponent, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_UpdateValidationStoreFrontView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcUpdateValidationStoreFrontView', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(eq(send(fld(this, f_newStoreFrontInterface), jm_isValid, []), false), [
                set(l_valid, false)], []),
            if(eq(scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])]), null), [
                set(l_valid, false)], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UpdateValidationStoreFrontView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcUpdateValidationStoreFrontView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(fld(this, f_newStoreFrontInterface), jm_isValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_newStoreFrontInterface), jm_validationInfo, [])]))], []),
            if(eq(scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])]), null), [
                do(send(l_stringBuffer, jm_append, ["Store does not exist<br>"]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_UpdateValidationStoreFrontView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcUpdateValidationStoreFrontView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateValidationStoreFrontView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcUpdateValidationStoreFrontView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcStoreFrontComponent', jm_getTransformInfoInterface, []))]).

