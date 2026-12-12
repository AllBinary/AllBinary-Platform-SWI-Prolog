% Generated Code Do Not Modify

jclass('JcAddValidationStoreFrontView', 'JcHttpContextView', ['JcValidationComponentInterface'], [f_logUtil_AddValidationStoreFrontView = null, f_newStoreFrontInterface = null], [], 'views.admin.storefront', class).

jmethod('JcAddValidationStoreFrontView', s, jclinit, [],
    [nop,
        do(scall('JcHttpContextView', jclinit, []))]).

    
jmethod('JcAddValidationStoreFrontView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcAddValidationStoreFrontView', jinit_JcAddValidationStoreFrontView, [l_transformInfoInterface], false))]).

jmethod('JcAddValidationStoreFrontView', i, jinit_JcAddValidationStoreFrontView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcHttpContextView', jinit_JcHttpContextView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_AddValidationStoreFrontView), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_newStoreFrontInterface), new('JcStoreFront', [send(send(this, jm_getPageContext, []), jm_getRequest, [])])),
        if(eq(send(fld(this, f_newStoreFrontInterface), jm_getName, []), null), [
            do(send(fld(this, f_newStoreFrontInterface), jm_setName, [send(send(this, jm_getWeblisketSession, []), jm_getStoreName, [])]))], [])]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_isValid, [],
    [nop,
        try([
            local(l_valid, true),
            if(eq(send(fld(this, f_newStoreFrontInterface), jm_isValid, []), false), [
                set(l_valid, false)], []),
            if(ne(scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])]), null), [
                set(l_valid, false)], []),
            if(send(scall('JcAbFile', jm_createAbFileFromAbPath, [new('JcAbPath', [send(this, jm_getStoreViewsPath, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])]), jm_isFile, []), [
                set(l_valid, false)], []),
            ret(l_valid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddValidationStoreFrontView), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_getStoreViewsPath, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getMainPath, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            if(eq(send(fld(this, f_newStoreFrontInterface), jm_isValid, []), false), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_newStoreFrontInterface), jm_validationInfo, [])]))], []),
            if(ne(scall('JcStoreFrontFactory', jm_getInstance, [send(fld(this, f_newStoreFrontInterface), jm_getName, [])]), null), [
                do(send(l_stringBuffer, jm_append, ["Store name already used<br/>"]))], []),
            if(send(scall('JcAbFile', jm_createAbFileFromAbPath, [new('JcAbPath', [send(this, jm_getStoreViewsPath, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])]), jm_isFile, []), [
                do(send(l_stringBuffer, jm_append, ["Store name clashes with template name<br/>"]))], []),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_AddValidationStoreFrontView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_view, [],
    [nop,
        ret(send(scall('JcValidationOnlyTempUtil', jm_getInstance, []), jm_view, [this]))]).

    
jmethod('JcAddValidationStoreFrontView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcHttpContextView', jm_getTransformInfoInterface, []))]).

