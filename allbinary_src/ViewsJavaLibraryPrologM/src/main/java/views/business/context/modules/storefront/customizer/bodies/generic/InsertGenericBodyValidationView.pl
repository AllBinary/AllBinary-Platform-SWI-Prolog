% Generated Code Do Not Modify

jclass('JcInsertGenericBodyValidationView', 'JcGenericBodyCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_InsertGenericBodyValidationView = null], [], 'views.business.context.modules.storefront.customizer.bodies.generic', class).

jmethod('JcInsertGenericBodyValidationView', s, jclinit, [],
    [nop,
        do(scall('JcGenericBodyCustomizerView', jclinit, []))]).

    
jmethod('JcInsertGenericBodyValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertGenericBodyValidationView', jinit_JcInsertGenericBodyValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertGenericBodyValidationView', i, jinit_JcInsertGenericBodyValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcGenericBodyCustomizerView', jinit_JcGenericBodyCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertGenericBodyValidationView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_requestHashMap, send(new('JcRequestParams', [send(this, jm_getPageContext, [])]), jm_toHashMap, [])),
        set(fld(this, f_body), new('JcGenericBodyValidation', [l_requestHashMap]))]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertGenericBodyValidationView), jm_putF, ["Started Validation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_isValid, send(fld(this, f_body), jm_isValid, [])),
            if(eq(l_isValid, true), [
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), fld(this, f_body)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertGenericBodyValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_body), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertGenericBodyValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_view, [],
    [nop,
        try([
            ret(send(scall('JcStoreCustomizerComponentUtil', jm_getInstance, []), jm_generate, [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_InsertGenericBodyValidationView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInsertGenericBodyValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcGenericBodyCustomizerView', jm_getTransformInfoInterface, []))]).

