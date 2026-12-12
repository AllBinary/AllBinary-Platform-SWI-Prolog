% Generated Code Do Not Modify

jclass('JcCategory', 'JObject', ['JcCategoryInterface'], [f_logUtil = null, f_commonStrings = null, f_categoryHierarchyInterface = null, f_categoryPropertiesInterface = null, f_childCategoryVector = null, f_typeVector = null, f_PROPERTIES = null, f_CATEGORY = null], ['NOT_ROOT' = null], 'org.allbinary.business.category', class).

jmethod('JcCategory', s, jclinit, [],
    [nop,
        set(sf('JcCategory', 'NOT_ROOT'), "This is not the root so it has no file path.")]).

    
jmethod('JcCategory', s, jnew, [l_categoryPropertiesFactoryInterface],
    [ret(alloc('JcCategory', jinit_JcCategory, [l_categoryPropertiesFactoryInterface], false))]).

jmethod('JcCategory', i, jinit_JcCategory, [l_categoryPropertiesFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_childCategoryVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_typeVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_PROPERTIES), 1),
        set(fld(this, f_CATEGORY), 0),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, "Category(CategoryPropertiesFactoryInterface)"]))], []),
        set(fld(this, f_categoryPropertiesInterface), send(l_categoryPropertiesFactoryInterface, jm_getInstance, [])),
        set(fld(this, f_categoryHierarchyInterface), new('JcCategoryHierarchy', [this, this])),
        do(send(this, jm_log, []))]).

    
jmethod('JcCategory', s, jnew, [l_categoryPropertiesFactoryInterface, l_level],
    [ret(alloc('JcCategory', jinit_JcCategory, [l_categoryPropertiesFactoryInterface, l_level], false))]).

jmethod('JcCategory', i, jinit_JcCategory, [l_categoryPropertiesFactoryInterface, l_level],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_childCategoryVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_typeVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_PROPERTIES), 1),
        set(fld(this, f_CATEGORY), 0),
        set(fld(this, f_categoryPropertiesInterface), send(l_categoryPropertiesFactoryInterface, jm_getInstance, [])),
        set(fld(this, f_categoryHierarchyInterface), new('JcCategoryHierarchy', [this, this, l_level])),
        do(send(this, jm_log, []))]).

    
jmethod('JcCategory', s, jnew, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [ret(alloc('JcCategory', jinit_JcCategory, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface], false))]).

jmethod('JcCategory', i, jinit_JcCategory, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_childCategoryVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_typeVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_PROPERTIES), 1),
        set(fld(this, f_CATEGORY), 0),
        set(fld(this, f_categoryPropertiesInterface), send(l_categoryPropertiesFactoryInterface, jm_getInstance, [])),
        set(fld(this, f_categoryHierarchyInterface), new('JcCategoryHierarchy', [l_rootCategoryInterface, l_parentCategoryInterface])),
        do(send(this, jm_log, []))]).

    
jmethod('JcCategory', i, jm_getKey, [],
    [nop,
        ret(send(fld(this, f_categoryPropertiesInterface), jm_getKey, []))]).

    
jmethod('JcCategory', i, jm_getRootFilePath, [],
    [nop,
        local(l_rootAbPath, new('JcAbPath', [sf('JcCategory', 'NOT_ROOT'), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
        local(l_categoryInterface, send(fld(this, f_categoryHierarchyInterface), jm_getRoot, [])),
        if(send(send(l_categoryInterface, jm_getProperties, []), jm_isRoot, []), [
            local(l_rootCategoryPropertiesInterface, send(l_categoryInterface, jm_getProperties, [])),
            set(l_rootAbPath, send(l_rootCategoryPropertiesInterface, jm_getRootFilePath, []))], []),
        ret(l_rootAbPath)]).

    
jmethod('JcCategory', i, jm_getFilePath, [],
    [nop,
        ret(new('JcAbPath', [cat(str(send(send(this, jm_getRootFilePath, []), jm_toString, [])), str(send(send(send(this, jm_getProperties, []), jm_getPath, [send(this, jm_getHierarchy, [])]), jm_toString, []))), send(send(this, jm_getProperties, []), jm_getFileName, [])]))]).

    
jmethod('JcCategory', i, jm_getWebAppPath, [],
    [nop,
        local(l_categoryInterface, send(fld(this, f_categoryHierarchyInterface), jm_getRoot, [])),
        ret(send(send(l_categoryInterface, jm_getProperties, []), jm_getWebAppPath, []))]).

    
jmethod('JcCategory', i, jm_getPath, [],
    [nop,
        ret(send(fld(this, f_categoryPropertiesInterface), jm_getPath, [fld(this, f_categoryHierarchyInterface)]))]).

    
jmethod('JcCategory', i, jm_addChildProperty, [l_categoryPropertiesInterface],
    [nop,
        do(send(fld(this, f_typeVector), jm_add, [fld(this, f_PROPERTIES)])),
        ret(send(fld(this, f_childCategoryVector), jm_add, [l_categoryPropertiesInterface]))]).

    
jmethod('JcCategory', i, jm_addChild, [l_categoryInterface],
    [nop,
        do(send(this, jm_removeDuplicateChild, [l_categoryInterface])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["adding", this, "addChild"]))], []),
        local(l_childCategoryHierarchyInterface, send(l_categoryInterface, jm_getHierarchy, [])),
        do(send(l_childCategoryHierarchyInterface, jm_setParent, [this])),
        do(send(l_childCategoryHierarchyInterface, jm_setRoot, [send(send(this, jm_getHierarchy, []), jm_getRoot, [])])),
        do(send(l_categoryInterface, jm_setHierarchy, [l_childCategoryHierarchyInterface])),
        do(send(fld(this, f_typeVector), jm_add, [fld(this, f_CATEGORY)])),
        ret(send(fld(this, f_childCategoryVector), jm_add, [l_categoryInterface]))]).

    
jmethod('JcCategory', i, jm_getChildNodes, [],
    [nop,
        ret(fld(this, f_childCategoryVector))]).

    
jmethod('JcCategory', i, jm_removeChild, [l_categoryInterface],
    [nop,
        local(l_removalVector, new('JcBasicArrayListD', [])),
        local(l_bool_return, false),
        local(l_size, send(fld(this, f_childCategoryVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(fld(this, f_CATEGORY), send(fld(this, f_typeVector), jm_get, [l_index])), [
                local(l_anyType, send(fld(this, f_childCategoryVector), jm_get, [l_index])),
                local(l_currentCategoryInterface, l_anyType),
                if(eq(send(send(send(l_currentCategoryInterface, jm_getProperties, []), jm_getValue, []), jm_compareTo, [send(send(l_categoryInterface, jm_getProperties, []), jm_getValue, [])]), 0), [
                    do(send(l_removalVector, jm_add, [l_currentCategoryInterface])),
                    set(l_bool_return, true)], [])], [])]),
        do(send(this, jm_removal, [l_removalVector])),
        ret(l_bool_return)]).

    
jmethod('JcCategory', i, jm_removal, [l_removalVector],
    [nop,
        local(l_removalSize, send(l_removalVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_removalSize), [do(pre(l_index, i, 1))], [
            local(l_anyType, send(l_removalVector, jm_get, [l_index])),
            local(l_objectIndex, send(fld(this, f_childCategoryVector), jm_indexOf, [l_anyType])),
            do(send(fld(this, f_typeVector), jm_remove, [l_objectIndex])),
            do(send(fld(this, f_childCategoryVector), jm_remove, [l_objectIndex]))])]).

    
jmethod('JcCategory', i, jm_removeDuplicateChild, [l_categoryInterface],
    [nop,
        local(l_removalVector, new('JcBasicArrayListD', [])),
        local(l_bool_return, false),
        local(l_size, send(fld(this, f_childCategoryVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, send(fld(this, f_childCategoryVector), jm_get, [l_index])),
            if(eq(fld(this, f_PROPERTIES), send(fld(this, f_typeVector), jm_get, [l_index])), [
                local(l_categoryPropertiesInterface, l_anyType),
                if(eq(send(send(send(l_categoryInterface, jm_getProperties, []), jm_getValue, []), jm_compareTo, [send(l_categoryPropertiesInterface, jm_getValue, [])]), 0), [
                    do(send(l_removalVector, jm_add, [l_categoryPropertiesInterface])),
                    set(l_bool_return, true),
                    break], [])], [
                if(eq(fld(this, f_CATEGORY), send(fld(this, f_typeVector), jm_get, [l_index])), [
                local(l_existingCategoryInterface, l_anyType),
                local(l_categoryPropertiesInterface, send(l_existingCategoryInterface, jm_getProperties, [])),
                if(eq(send(send(send(l_categoryInterface, jm_getProperties, []), jm_getValue, []), jm_compareTo, [send(l_categoryPropertiesInterface, jm_getValue, [])]), 0), [
                    do(send(l_removalVector, jm_add, [l_existingCategoryInterface])),
                    set(l_bool_return, true),
                    break], [])], [])])]),
        do(send(this, jm_removal, [l_removalVector])),
        ret(l_bool_return)]).

    
jmethod('JcCategory', i, jm_isLeaf, [],
    [nop,
        if(eq(fld(this, f_childCategoryVector), null), [
            throw(new('JcException', ["Category Error"]))], []),
        if(eq(send(fld(this, f_childCategoryVector), jm_size, []), 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcCategory', i, jm_getProperties, [],
    [nop,
        ret(fld(this, f_categoryPropertiesInterface))]).

    
jmethod('JcCategory', i, jm_setProperties, [l_categoryPropertiesInterface],
    [nop,
        set(fld(this, f_categoryPropertiesInterface), l_categoryPropertiesInterface)]).

    
jmethod('JcCategory', i, jm_getHierarchy, [],
    [nop,
        ret(fld(this, f_categoryHierarchyInterface))]).

    
jmethod('JcCategory', i, jm_setHierarchy, [l_categoryHierarchyInterface],
    [nop,
        set(fld(this, f_categoryHierarchyInterface), l_categoryHierarchyInterface)]).

    
jmethod('JcCategory', i, jm_isValid, [],
    [nop,
        if(not(send(send(fld(this, f_categoryPropertiesInterface), jm_isValid, []), jm_booleanValue, [])), [
            ret(false)], []),
        local(l_size, send(fld(this, f_childCategoryVector), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, send(fld(this, f_childCategoryVector), jm_get, [l_index])),
            if(eq(fld(this, f_PROPERTIES), send(fld(this, f_typeVector), jm_get, [l_index])), [
                local(l_categoryPropertiesInterface, l_anyType),
                if(not(send(send(l_categoryPropertiesInterface, jm_isValid, []), jm_booleanValue, [])), [
                    ret(false)], [])], [
                if(eq(fld(this, f_CATEGORY), send(fld(this, f_typeVector), jm_get, [l_index])), [
                local(l_categoryInterface, l_anyType),
                if(not(send(send(l_categoryInterface, jm_isValid, []), jm_booleanValue, [])), [
                    ret(false)], [])], [])])]),
        ret(true)]).

    
jmethod('JcCategory', i, jm_toValidationInfoDoc, [],
    [nop,
        ret(null)]).

    
jmethod('JcCategory', i, jm_toValidationInfoNode, [l_document],
    [nop,
        ret(null)]).

    
jmethod('JcCategory', i, jm_validationInfo, [],
    [nop,
        ret(null)]).

    
jmethod('JcCategory', i, jm_toHashMap, [],
    [nop,
        local(l_categoryHashMap, send(fld(this, f_categoryPropertiesInterface), jm_toHashMap, [])),
        ret(l_categoryHashMap)]).

    
jmethod('JcCategory', i, jm_toVector, [],
    [nop,
        local(l_categoryVector, send(fld(this, f_categoryPropertiesInterface), jm_toVector, [])),
        do(send(l_categoryVector, jm_add, [fld(this, f_childCategoryVector)])),
        ret(l_categoryVector)]).

    
jmethod('JcCategory', i, jm_log, [],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Category Name: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_categoryPropertiesInterface), jm_getValue, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nPath = ")])),
            do(send(l_stringBuffer, jm_append, [send(send(this, jm_getPath, []), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [jesc("\\nFile Path: ")])),
            do(send(l_stringBuffer, jm_append, [send(send(this, jm_getFilePath, []), jm_toString, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "log()"]))], [])]).

