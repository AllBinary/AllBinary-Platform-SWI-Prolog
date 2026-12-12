% Generated Code Do Not Modify

jclass('JcThemeValidation', 'JObject', ['JcThemeInterface', 'JcValidationInterface', 'JcDomNodeInterface', 'JcCompositeTransformInfoInterface'], [f_logUtil = null, f_commonStrings = null, f_transformInfoInterface = null, f_styleValidationInterface = null, f_themeName = null, f_themePreviewImageName = null, f_webAppAbPath = null, f_categoryAbPath = null, f_fileAbPath = null], [], 'org.allbinary.logic.visual.theme', class).

jmethod('JcThemeValidation', s, jclinit, [],
    [nop]).

    
jmethod('JcThemeValidation', s, jnew, [l_transformInfoInterface, l_cssStyleValidation, l_categoryThemePath],
    [ret(alloc('JcThemeValidation', jinit_JcThemeValidation, [l_transformInfoInterface, l_cssStyleValidation, l_categoryThemePath], false))]).

jmethod('JcThemeValidation', i, jinit_JcThemeValidation, [l_transformInfoInterface, l_cssStyleValidation, l_categoryThemePath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
        local(l_pathUtil, scall('JcPathUtil', jm_getInstance, [])),
        set(fld(this, f_categoryAbPath), send(l_pathUtil, jm_removeNameFromPath, [l_categoryThemePath])),
        set(fld(this, f_themeName), send(l_pathData, jm_getNameFromPath, [l_categoryThemePath])),
        set(fld(this, f_styleValidationInterface), l_cssStyleValidation),
        do(send(this, jm_init, []))]).

    
jmethod('JcThemeValidation', s, jnew, [l_transformInfoInterface, l_hashMap],
    [ret(alloc('JcThemeValidation', jinit_JcThemeValidation, [l_transformInfoInterface, l_hashMap], false))]).

jmethod('JcThemeValidation', i, jinit_JcThemeValidation, [l_transformInfoInterface, l_hashMap],
    [ret(overload(this, [jinit_JcThemeValidation__1, jinit_JcThemeValidation__2], [['L:JcTransformInfoInterface', 'L:JcHashMap'], ['L:JcStoreThemeCategoryInterface', 'L:JcNode']], [l_transformInfoInterface, l_hashMap]))]).

jmethod('JcThemeValidation', i, jinit_JcThemeValidation__1, [l_transformInfoInterface, l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        local(l_categoryThemeAbPath, new('JcAbPath', [send(l_hashMap, jm_get, [fld(scall('JcThemeData', jm_getInstance, []), f_PATH)]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_pathData, scall('JcAbPathData', jm_getInstance, [])),
        local(l_pathUtil, scall('JcPathUtil', jm_getInstance, [])),
        set(fld(this, f_categoryAbPath), send(l_pathUtil, jm_removeNameFromPath, [send(l_categoryThemeAbPath, jm_toString, [])])),
        set(fld(this, f_themeName), send(l_pathData, jm_getNameFromPath, [send(l_categoryThemeAbPath, jm_toString, [])])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["CategoryThemePath: "])),
            do(send(l_stringBuffer, jm_append, [send(l_categoryThemeAbPath, jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [" & CategoryPath: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_categoryAbPath), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [" & ThemeName: "])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_themeName)])),
            do(send(fld(this, f_logUtil), jm_putF, ["Http Request Constructor", this, send(l_stringBuffer, jm_toString, [])]))], []),
        do(send(this, jm_init, []))]).

    
jmethod('JcThemeValidation', i, jinit_JcThemeValidation__2, [l_storeThemeCategoryInterface, l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), send(l_storeThemeCategoryInterface, jm_getTransformInfoInterface, [])),
        set(fld(this, f_categoryAbPath), send(l_storeThemeCategoryInterface, jm_getPath, [])),
        local(l_themeNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcThemeData', jm_getInstance, []), f_NAME), send(l_node, jm_getChildNodes, [])])),
        local(l_valueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_themeNameNode, jm_getChildNodes, [])])),
        set(fld(this, f_themeName), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_valueNode])),
        local(l_previewImageNameNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcThemeData', jm_getInstance, []), f_PREVIEW_IMAGE_NAME), send(l_node, jm_getChildNodes, [])])),
        local(l_previewImageNameValueNode, scall('JcDomSearchHelper', jm_getNode, [sf('JcDomData', 'VALUE'), send(l_previewImageNameNode, jm_getChildNodes, [])])),
        set(fld(this, f_themePreviewImageName), scall('JcDomNodeHelper', jm_getTextNodeValue, [l_previewImageNameValueNode])),
        set(fld(this, f_webAppAbPath), send(l_storeThemeCategoryInterface, jm_getWebAppPath, [])),
        do(send(this, jm_init, [l_storeThemeCategoryInterface]))]).

    
jmethod('JcThemeValidation', i, jm_init, [],
    [nop,
        local(l_categoryFactoryInterface, new('JcStoreThemeCategoryFactory', [send(this, jm_getTransformInfoInterface, [])])),
        local(l_categoryLoaderInterface, scall('JcCategoryLoaderFactory', jm_getInstance, [l_categoryFactoryInterface])),
        local(l_rootStoreThemeCategoryInterface, send(l_categoryFactoryInterface, jm_getRootInstance, [])),
        do(send(this, jm_init, [l_rootStoreThemeCategoryInterface]))]).

    
jmethod('JcThemeValidation', i, jm_init, [l_storeThemeCategoryInterface],
    [nop,
        set(fld(this, f_fileAbPath), new('JcAbPath', [cat(str(send(send(l_storeThemeCategoryInterface, jm_getRootFilePath, []), jm_toString, [])), str(send(fld(this, f_categoryAbPath), jm_toString, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_webAppAbPath), send(l_storeThemeCategoryInterface, jm_getWebAppPath, []))]).

    
jmethod('JcThemeValidation', i, jm_getTransformInfoInterface, [],
    [nop,
        ret(fld(this, f_transformInfoInterface))]).

    
jmethod('JcThemeValidation', i, jm_getName, [],
    [nop,
        ret(fld(this, f_themeName))]).

    
jmethod('JcThemeValidation', i, jm_getPreviewImageName, [],
    [nop,
        ret(fld(this, f_themePreviewImageName))]).

    
jmethod('JcThemeValidation', i, jm_getPreviewImagePath, [],
    [nop,
        ret(cat(str(send(fld(this, f_webAppAbPath), jm_toString, [])), str(send(fld(this, f_categoryAbPath), jm_toString, []))))]).

    
jmethod('JcThemeValidation', i, jm_getPath, [],
    [nop,
        ret(send(fld(this, f_categoryAbPath), jm_toString, []))]).

    
jmethod('JcThemeValidation', i, jm_getCssStyleValidation, [],
    [nop,
        if(eq(fld(this, f_styleValidationInterface), null), [
            local(l_cssStyleFileAbPath, new('JcAbPath', [send(fld(this, f_fileAbPath), jm_toString, []), cat(str(cat(str(fld(this, f_themeName)), str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)))), str(fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION)))])),
            local(l_cryptFileReader, new('JcCryptFileReader', [fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcCategoryData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)])),
            local(l_document, scall('JcDomDocumentHelper', jm_create, [send(l_cryptFileReader, jm_get, [l_cssStyleFileAbPath])])),
            set(fld(this, f_styleValidationInterface), new('JcCssStyleValidation', [l_document]))], []),
        ret(fld(this, f_styleValidationInterface))]).

    
jmethod('JcThemeValidation', i, jm_isValid, [],
    [nop,
        try([
            local(l_isValid, true),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [send(fld(this, f_categoryAbPath), jm_toString, []), sf('JcAbSqlData', 'MINSTRING'), sf('JcAbSqlData', 'MAXSTRING')])), [
                set(l_isValid, false)], []),
            if(not(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [fld(this, f_themeName), sf('JcAbSqlData', 'MINSTRING'), sf('JcAbSqlData', 'MAXSTRING')])), [
                set(l_isValid, false)], []),
            if(not(send(send(send(this, jm_getCssStyleValidation, []), jm_isValid, []), jm_booleanValue, [])), [
                set(l_isValid, false)], []),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEW)]), [
                do(send(fld(this, f_logUtil), jm_putF, [cat(str("End: "), str(l_isValid)), this, fld(fld(this, f_commonStrings), f_IS_VALID)]))], []),
            ret(l_isValid)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to validate form", this, fld(fld(this, f_commonStrings), f_IS_VALID), l_e]))], []),
            ret(false)])], none)]).

    
jmethod('JcThemeValidation', i, jm_validationInfo, [],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Theme Validation Error"])),
            ret(send(l_stringBuffer, jm_toString, []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_VIEWERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, ["Failed to generate validation error info", this, "validationInfo()", l_e]))], []),
            ret("Error Validating Form")])], none)]).

    
jmethod('JcThemeValidation', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcThemeValidation', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcThemeValidation', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getName, []))]).

    
jmethod('JcThemeValidation', i, jm_toVector, [],
    [nop,
        local(l_vector, new('JcBasicArrayListD', [])),
        do(send(l_vector, jm_add, [send(this, jm_getName, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getPath, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getPreviewImageName, [])])),
        do(send(l_vector, jm_add, [send(this, jm_getPreviewImagePath, [])])),
        ret(l_vector)]).

    
jmethod('JcThemeValidation', i, jm_toHashMap, [],
    [nop,
        local(l_themeData, scall('JcThemeData', jm_getInstance, [])),
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_hashMap, jm_put, [fld(l_themeData, f_NAME), send(this, jm_getName, [])])),
        do(send(l_hashMap, jm_put, [fld(l_themeData, f_PATH), send(this, jm_getPath, [])])),
        do(send(l_hashMap, jm_put, [fld(l_themeData, f_PREVIEW_IMAGE_NAME), send(this, jm_getPreviewImageName, [])])),
        do(send(l_hashMap, jm_put, [fld(l_themeData, f_PREVIEW_IMAGE_PATH), send(this, jm_getPreviewImagePath, [])])),
        ret(l_hashMap)]).

    
jmethod('JcThemeValidation', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcThemeData', jm_getInstance, []), f_NAME), send(this, jm_toHashMap, [])])),
        local(l_domNodeInterface, send(this, jm_getCssStyleValidation, [])),
        do(send(l_node, jm_appendChild, [send(l_domNodeInterface, jm_toXmlNode, [l_document])])),
        ret(l_node)]).

