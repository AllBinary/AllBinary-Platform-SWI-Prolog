% Generated Code Do Not Modify

jclass('JcInsertCssValidationView', 'JcCssCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_InsertCssValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.style.css.template.retail', class).

jmethod('JcInsertCssValidationView', s, jclinit, [],
    [nop,
        do(scall('JcCssCustomizerView', jclinit, []))]).

    
jmethod('JcInsertCssValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertCssValidationView', jinit_JcInsertCssValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertCssValidationView', i, jinit_JcInsertCssValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcCssCustomizerView', jinit_JcCssCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertCssValidationView), scall('JcLogUtil', jm_getInstance, [])),
        local(l_requestHashMap, send(new('JcNameSpaceRequestParams', [send(this, jm_getPageContext, [])]), jm_toHashMap, [])),
        set(fld(this, f_styleValidationInterface), new('JcCssStyleValidation', [l_requestHashMap]))]).

    
jmethod('JcInsertCssValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertCssValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertCssValidationView), jm_putF, ["Started Validation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(eq(l_isValid, true), [
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), fld(this, f_styleValidationInterface)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertCssValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertCssValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertCssValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertCssValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertCssValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertCssValidationView', i, jm_view, [],
    [nop,
        try([
            ret(send(scall('JcStoreCustomizerComponentUtil', jm_getInstance, []), jm_generate, [fld(this, f_abeClientInformation), send(this, jm_getTransformInfoInterface, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_TAGHELPERERROR)]), [
                do(send(fld(this, f_logUtil_InsertCssValidationView), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "view()", l_e]))], []),
            throw(l_e)])], none)]).

    
jmethod('JcInsertCssValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcCssCustomizerView', jm_getTransformInfoInterface, []))]).

