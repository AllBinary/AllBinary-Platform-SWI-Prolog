% Generated Code Do Not Modify

jclass('JcRootStoreCategoryProperties', 'JObject', ['JcRootCategoryPropertiesInterface', 'JcCategoryPropertiesInterface'], [f_logUtil = null, f_pathData = null, f_fileAbPath = null, f_abPath = null, f_category = null, f_isRealRoot = false, f_webAppAbPath = null, f_transformInfoInterface = null], [], 'org.allbinary.business.category.properties.root.store', class).

jmethod('JcRootStoreCategoryProperties', s, jclinit, [],
    [nop]).

    
jmethod('JcRootStoreCategoryProperties', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcRootStoreCategoryProperties', jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface], false))]).

jmethod('JcRootStoreCategoryProperties', i, jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_abPath), scall('JcAbPath', jm_createAbPath, [])),
        set(fld(this, f_category), fld(scall('JcCategoryData', jm_getInstance, []), f_ROOTCATEGORY)),
        set(fld(this, f_isRealRoot), true),
        do(send(this, jm_initPath, [])),
        do(send(this, jm_log, []))]).

    
jmethod('JcRootStoreCategoryProperties', s, jnew, [l_transformInfoInterface, l_categoryAbPath],
    [ret(alloc('JcRootStoreCategoryProperties', jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface, l_categoryAbPath], false))]).

jmethod('JcRootStoreCategoryProperties', i, jinit_JcRootStoreCategoryProperties, [l_transformInfoInterface, l_categoryAbPath],
    [ret(overload(this, [jinit_JcRootStoreCategoryProperties__1, jinit_JcRootStoreCategoryProperties__2, jinit_JcRootStoreCategoryProperties__3], [['L:JcTransformInfoInterface', 'L:JcAbPath'], ['L:JcTransformInfoInterface', 'L:JcNode'], ['L:JcTransformInfoInterface', 'L:JcHashMap']], [l_transformInfoInterface, l_categoryAbPath]))]).

jmethod('JcRootStoreCategoryProperties', i, jinit_JcRootStoreCategoryProperties__1, [l_transformInfoInterface, l_categoryAbPath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        set(fld(this, f_abPath), l_categoryAbPath),
        set(fld(this, f_category), send(fld(this, f_pathData), jm_getNameFromPath, [send(l_categoryAbPath, jm_toString, [])])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_category)]), [
            set(fld(this, f_isRealRoot), true),
            set(fld(this, f_category), fld(scall('JcCategoryData', jm_getInstance, []), f_ROOTCATEGORY))], []),
        do(send(this, jm_initPath, [])),
        do(send(this, jm_log, []))]).

    
jmethod('JcRootStoreCategoryProperties', i, jinit_JcRootStoreCategoryProperties__2, [l_transformInfoInterface, l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        local(l_categoryPath, scall('JcCategoryUtil', jm_getNameFromNode, [l_node])),
        set(fld(this, f_abPath), new('JcAbPath', [l_categoryPath, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_category), send(fld(this, f_pathData), jm_getNameFromPath, [l_categoryPath])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_category)]), [
            set(fld(this, f_isRealRoot), true),
            set(fld(this, f_category), fld(scall('JcCategoryData', jm_getInstance, []), f_ROOTCATEGORY))], []),
        do(send(this, jm_initPath, [])),
        do(send(this, jm_log, []))]).

    
jmethod('JcRootStoreCategoryProperties', i, jinit_JcRootStoreCategoryProperties__3, [l_transformInfoInterface, l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_pathData), scall('JcAbPathData', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface),
        local(l_categoryPath, rt(newString, [send(l_categoryPropertiesHashMap, jm_get, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)])])),
        set(fld(this, f_abPath), new('JcAbPath', [l_categoryPath, fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        set(fld(this, f_category), send(fld(this, f_pathData), jm_getNameFromPath, [l_categoryPath])),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isEmpty, [fld(this, f_category)]), [
            set(fld(this, f_isRealRoot), true),
            set(fld(this, f_category), fld(scall('JcCategoryData', jm_getInstance, []), f_ROOTCATEGORY))], []),
        do(send(this, jm_initPath, [])),
        do(send(this, jm_log, []))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_initPath, [],
    [nop,
        local(l_transformInfoHttpStoreInterface, fld(this, f_transformInfoInterface)),
        local(l_storeFrontInterface, scall('JcStoreFrontFactory', jm_getInstance, [send(l_transformInfoHttpStoreInterface, jm_getStoreName, [])])),
        local(l_postPath, cat(str(send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])), str(send(l_storeFrontInterface, jm_getCategoryPath, [])))),
        local(l_httpServletRequest, send(send(l_transformInfoHttpStoreInterface, jm_getPageContext, []), jm_getRequest, [])),
        set(fld(this, f_webAppAbPath), new('JcAbPath', [cat(str(send(l_httpServletRequest, jm_getContextPath, [])), str(l_postPath)), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        do(send(this, jm_setRootFilePath, [new('JcAbPath', [cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(l_postPath)), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])]))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_isRealRoot, [],
    [nop,
        ret(fld(this, f_isRealRoot))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_isRoot, [],
    [nop,
        ret(true)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getValue, []))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_setPath, [l_path],
    [nop,
        set(fld(this, f_abPath), l_path)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_setRootFilePath, [l_value],
    [nop,
        set(fld(this, f_fileAbPath), l_value)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_getRootFilePath, [],
    [nop,
        ret(fld(this, f_fileAbPath))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_category))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_getWebAppPath, [],
    [nop,
        ret(fld(this, f_webAppAbPath))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_getPath, [l_categoryHierarchyInterface],
    [nop,
        ret(fld(this, f_abPath))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_getFileName, [],
    [nop,
        ret(cat(str(cat(str(send(this, jm_getValue, [])), str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)))), str(fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION))))]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_setValue, [l_value],
    [nop,
        set(fld(this, f_category), l_value)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_toHashMap, [],
    [nop,
        local(l_categoryHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_categoryHashMap, jm_put, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), send(this, jm_getValue, [])])),
        ret(l_categoryHashMap)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_toVector, [],
    [nop,
        local(l_categoryVector, new('JcBasicArrayListD', [])),
        do(send(l_categoryVector, jm_add, [send(this, jm_getValue, [])])),
        ret(l_categoryVector)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcRootStoreCategoryProperties', i, jm_log, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["filePath = "]), jm_append, [send(fld(this, f_fileAbPath), jm_toString, [])]), jm_append, [jesc("\\npath = ")]), jm_append, [send(fld(this, f_abPath), jm_toString, [])]), jm_append, [jesc("\\ncategory = ")]), jm_append, [fld(this, f_category)]), jm_toString, []), this, "log()"]))], [])]).

