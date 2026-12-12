% Generated Code Do Not Modify

jclass('JcRootCategoryPropertiesAbstract', 'JObject', ['JcRootCategoryPropertiesInterface'], [f_category = null, f_fileName = null], [], 'org.allbinary.business.category.properties.root', class).

jmethod('JcRootCategoryPropertiesAbstract', s, jclinit, [],
    [nop]).

    
jmethod('JcRootCategoryPropertiesAbstract', s, jnew, [],
    [ret(alloc('JcRootCategoryPropertiesAbstract', jinit_JcRootCategoryPropertiesAbstract, [], false))]).

jmethod('JcRootCategoryPropertiesAbstract', i, jinit_JcRootCategoryPropertiesAbstract, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_category), fld(scall('JcCategoryData', jm_getInstance, []), f_ROOTCATEGORY)),
        set(fld(this, f_fileName), cat(str(cat(str(fld(this, f_category)), str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)))), str(fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION))))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getValue, []))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_category))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_setValue, [l_value],
    [nop,
        throw(new('JcException', ["No Value Allowed"]))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_setRootFilePath, [l_value],
    [ret(overload(this, [jm_setRootFilePath__1, jm_setRootFilePath__2], [['L:JcAbPath'], ['T']], [l_value]))]).

jmethod('JcRootCategoryPropertiesAbstract', i, jm_setRootFilePath__1, [l_value],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_setRootFilePath__2, [l_value],
    [nop,
        throw(new('JcException', ["No Value Allowed"]))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_getRootFilePath, [],
    [nop,
        throw(new('JcException', ["No Value Allowed"]))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_isRealRoot, [],
    [nop,
        throw(new('JcException', ["No A Real Root"]))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_isRoot, [],
    [nop,
        throw(new('JcException', ["Root but not implemented"]))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_getWebAppPath, [l_categoryHierarchyInterface],
    [nop,
        throw(new('JcException', ["Not Root"]))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_getPath, [l_categoryHierarchyInterface],
    [nop,
        ret(scall('JcAbPath', jm_createAbPath, []))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_getFileName, [],
    [nop,
        ret(fld(this, f_fileName))]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_isValid, [],
    [nop,
        ret(true)]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_toHashMap, [],
    [nop,
        local(l_categoryHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_categoryHashMap, jm_put, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), fld(this, f_category)])),
        ret(l_categoryHashMap)]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_toVector, [],
    [nop,
        local(l_categoryVector, new('JcBasicArrayListD', [])),
        do(send(l_categoryVector, jm_add, [fld(this, f_category)])),
        ret(l_categoryVector)]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcRootCategoryPropertiesAbstract', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

