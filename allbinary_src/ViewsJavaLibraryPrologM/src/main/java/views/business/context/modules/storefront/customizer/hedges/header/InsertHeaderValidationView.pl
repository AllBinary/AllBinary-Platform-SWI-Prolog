% Generated Code Do Not Modify

jclass('JcInsertHeaderValidationView', 'JcTopBarView', ['JcValidationComponentInterface'], [f_logUtil_InsertHeaderValidationView = null, f_LOGOPATH = null], [], 'views.business.context.modules.storefront.customizer.hedges.header', class).

jmethod('JcInsertHeaderValidationView', s, jclinit, [],
    [nop,
        do(scall('JcTopBarView', jclinit, []))]).

    
jmethod('JcInsertHeaderValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcInsertHeaderValidationView', jinit_JcInsertHeaderValidationView, [l_transformInfoInterface], false))]).

jmethod('JcInsertHeaderValidationView', i, jinit_JcInsertHeaderValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcTopBarView', jinit_JcTopBarView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_InsertHeaderValidationView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_LOGOPATH), "logo/"),
        local(l_multipartRequestHashMap, send(new('JcMultipartRequestParams', [send(this, jm_getPageContext, [])]), jm_toHashMap, [])),
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])])),
        local(l_fullPath, cat(str(cat(str(scall('JcURLGLOBALS', jm_getWebappPath, [])), str(send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])))), str(fld(this, f_LOGOPATH)))),
        do(send(l_multipartRequestHashMap, jm_put, [fld(scall('JcLogoData', jm_getInstance, []), f_IMAGEPATH), l_fullPath])),
        set(fld(this, f_heading), new('JcHeadingValidation', [l_multipartRequestHashMap]))]).

    
jmethod('JcInsertHeaderValidationView', i, jm_toXmlDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertHeaderValidationView', i, jm_isValid, [],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil_InsertHeaderValidationView), jm_putF, ["topbarValidation", this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            local(l_isValid, send(fld(this, f_heading), jm_isValid, [])),
            if(eq(l_isValid, true), [
                do(send(scall('JcCustomizerUtil', jm_getInstance, []), jm_insert, [send(this, jm_getTransformInfoInterface, []), this]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertHeaderValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcInsertHeaderValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_heading), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_InsertHeaderValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcInsertHeaderValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcInsertHeaderValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcInsertHeaderValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcTopBarView', jm_getTransformInfoInterface, []))]).

