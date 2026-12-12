% Generated Code Do Not Modify

jclass('JcEditThemeValidationView', 'JcThemeCustomizerView', ['JcValidationComponentInterface'], [f_logUtil_EditThemeValidationView = null], [], 'views.business.context.modules.storefront.customizer.includes.style.theme', class).

jmethod('JcEditThemeValidationView', s, jclinit, [],
    [nop,
        do(scall('JcThemeCustomizerView', jclinit, []))]).

    
jmethod('JcEditThemeValidationView', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcEditThemeValidationView', jinit_JcEditThemeValidationView, [l_transformInfoInterface], false))]).

jmethod('JcEditThemeValidationView', i, jinit_JcEditThemeValidationView, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JcThemeCustomizerView', jinit_JcThemeCustomizerView, [l_transformInfoInterface])),
        set(fld(this, f_logUtil_EditThemeValidationView), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcEditThemeValidationView', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            local(l_categoryFactoryInterface, new('JcStoreThemeCategoryFactory', [send(this, jm_getTransformInfoInterface, [])])),
            local(l_categoryLoaderInterface, scall('JcCategoryLoaderFactory', jm_getInstance, [l_categoryFactoryInterface])),
            local(l_rootStoreThemeCategoryInterface, send(l_categoryFactoryInterface, jm_getRootInstance, [])),
            local(l_storeThemeCategoryInterface, send(l_categoryLoaderInterface, jm_getAll, [l_rootStoreThemeCategoryInterface])),
            set(fld(this, f_validationInterface), new('JcStoreThemeCategoryPathValidationView', [l_storeThemeCategoryInterface])),
            set(l_isValid, send(fld(this, f_validationInterface), jm_isValid, [])),
            local(l_domNodeInterface, fld(this, f_validationInterface)),
            local(l_document, scall('JcDomDocumentHelper', jm_create, [])),
            do(send(l_document, jm_appendChild, [send(l_domNodeInterface, jm_toXmlNode, [l_document])])),
            local(l_documentString, scall('JcXmlDocumentHelper', jm_toString, [l_document])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditThemeValidationView), jm_putF, [cat(str("Setting Data: "), str(l_documentString)), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], []),
            do(send(send(this, jm_getTransformInfoInterface, []), jm_setData, [l_documentString])),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditThemeValidationView), jm_put, ["Failed to validate", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcEditThemeValidationView', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_validationInterface), jm_validationInfo, [])])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil_EditThemeValidationView), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Getting Validation Info")])], none)]).

    
jmethod('JcEditThemeValidationView', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcEditThemeValidationView', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcEditThemeValidationView', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(sup(this, 'JcThemeCustomizerView', jm_getTransformInfoInterface, []))]).

