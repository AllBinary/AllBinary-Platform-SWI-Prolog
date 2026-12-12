% Generated Code Do Not Modify

jclass('JcCategoryProperties', 'JObject', ['JcCategoryPropertiesInterface'], [f_logUtil = null, f_category = null], ['MAXDEPTH' = 0], 'org.allbinary.business.category.properties', class).

jmethod('JcCategoryProperties', s, jclinit, [],
    [nop,
        set(sf('JcCategoryProperties', 'MAXDEPTH'), 100)]).

    
jmethod('JcCategoryProperties', s, jnew, [l_name],
    [ret(alloc('JcCategoryProperties', jinit_JcCategoryProperties, [l_name], false))]).

jmethod('JcCategoryProperties', i, jinit_JcCategoryProperties, [l_name],
    [ret(overload(this, [jinit_JcCategoryProperties__1, jinit_JcCategoryProperties__2, jinit_JcCategoryProperties__3], [['T'], ['L:JcNode'], ['L:JcHashMap']], [l_name]))]).

jmethod('JcCategoryProperties', i, jinit_JcCategoryProperties__1, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_category), l_name)]).

    
jmethod('JcCategoryProperties', i, jinit_JcCategoryProperties__2, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_category), scall('JcCategoryUtil', jm_getNameFromNode, [l_node]))]).

    
jmethod('JcCategoryProperties', i, jinit_JcCategoryProperties__3, [l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_category), rt(newString, [send(l_categoryPropertiesHashMap, jm_get, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)])]))]).

    
jmethod('JcCategoryProperties', i, jm_isRealRoot, [],
    [nop,
        ret(false)]).

    
jmethod('JcCategoryProperties', i, jm_isRoot, [],
    [nop,
        ret(false)]).

    
jmethod('JcCategoryProperties', i, jm_getKey, [],
    [nop,
        ret(send(this, jm_getValue, []))]).

    
jmethod('JcCategoryProperties', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_category))]).

    
jmethod('JcCategoryProperties', i, jm_getPath, [l_categoryHierarchyInterface],
    [nop,
        local(l_abPathData, scall('JcAbPathData', jm_getInstance, [])),
        local(l_pathStringBuffer, new('JcStringMaker', [])),
        local(l_list, new('JcBasicArrayListD', [])),
        local(l_nextParentCategoryInterface, send(l_categoryHierarchyInterface, jm_getParent, [])),
        if(ne(this, send(l_nextParentCategoryInterface, jm_getProperties, [])), [
            local(l_depthIndex, 0),
            while(ne(l_nextParentCategoryInterface, null), [
                if(send(send(l_nextParentCategoryInterface, jm_getProperties, []), jm_isRealRoot, []), [
                    break], []),
                if(send(send(l_nextParentCategoryInterface, jm_getProperties, []), jm_isRoot, []), [
                    do(send(l_list, jm_addAt, [0, send(send(l_nextParentCategoryInterface, jm_getPath, []), jm_toString, [])]))], [
                    do(send(l_pathStringBuffer, jm_delete, [0, send(l_pathStringBuffer, jm_length, [])])),
                    do(send(l_list, jm_addAt, [0, send(send(send(l_pathStringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)]), jm_append, [send(send(l_nextParentCategoryInterface, jm_getProperties, []), jm_getValue, [])]), jm_toString, [])]))]),
                if(eq(l_nextParentCategoryInterface, send(send(l_nextParentCategoryInterface, jm_getHierarchy, []), jm_getParent, [])), [
                    break], []),
                set(l_nextParentCategoryInterface, send(send(l_nextParentCategoryInterface, jm_getHierarchy, []), jm_getParent, [])),
                do(pre(l_depthIndex, i, 1)),
                if(cmp(gt, l_depthIndex, sf('JcCategoryProperties', 'MAXDEPTH')), [
                    throw(new('JcException', ["Probably Major Error"]))], [])])], []),
        do(send(l_pathStringBuffer, jm_delete, [0, send(l_pathStringBuffer, jm_length, [])])),
        do(send(send(l_pathStringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)]), jm_append, [send(this, jm_getValue, [])])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_pathStringBuffer, jm_append, [send(l_list, jm_get, [l_index])]))]),
        do(send(l_pathStringBuffer, jm_append, [fld(l_abPathData, f_SEPARATOR)])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("path = "), str(send(l_pathStringBuffer, jm_toString, []))), this, "getPath"]))], []),
        ret(new('JcAbPath', [send(l_pathStringBuffer, jm_toString, []), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)]))]).

    
jmethod('JcCategoryProperties', i, jm_getFileName, [],
    [nop,
        ret(cat(str(cat(str(send(this, jm_getValue, [])), str(fld(scall('JcAbPathData', jm_getInstance, []), f_EXTENSION_SEP)))), str(fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION))))]).

    
jmethod('JcCategoryProperties', i, jm_getWebAppPath, [],
    [nop,
        throw(new('JcException', ["Not Root"]))]).

    
jmethod('JcCategoryProperties', i, jm_setValue, [l_value],
    [nop,
        set(fld(this, f_category), l_value)]).

    
jmethod('JcCategoryProperties', i, jm_isValid, [],
    [nop,
        local(l_returnBoolean, false),
        if(send(scall('JcStringValidationUtil', jm_getInstance, []), jm_isValidRequired, [fld(this, f_category), 1, sf('JcAbSqlData', 'MAXSTRING')]), [
            set(l_returnBoolean, true)], []),
        ret(l_returnBoolean)]).

    
jmethod('JcCategoryProperties', i, jm_toHashMap, [],
    [nop,
        local(l_categoryHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_categoryHashMap, jm_put, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), fld(this, f_category)])),
        ret(l_categoryHashMap)]).

    
jmethod('JcCategoryProperties', i, jm_toVector, [],
    [nop,
        local(l_categoryVector, new('JcBasicArrayListD', [])),
        do(send(l_categoryVector, jm_add, [fld(this, f_category)])),
        ret(l_categoryVector)]).

    
jmethod('JcCategoryProperties', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcCategoryProperties', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcCategoryProperties', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

