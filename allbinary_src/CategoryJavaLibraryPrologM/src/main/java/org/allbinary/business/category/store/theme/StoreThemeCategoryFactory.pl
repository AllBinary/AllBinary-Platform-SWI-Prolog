% Generated Code Do Not Modify

jclass('JcStoreThemeCategoryFactory', 'JObject', ['JcCategoryFactoryInterface'], [f_logUtil = null, f_commonStrings = null, f_transformInfoInterface = null], [], 'org.allbinary.business.category.store.theme', class).

jmethod('JcStoreThemeCategoryFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreThemeCategoryFactory', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcStoreThemeCategoryFactory', jinit_JcStoreThemeCategoryFactory, [l_transformInfoInterface], false))]).

jmethod('JcStoreThemeCategoryFactory', i, jinit_JcStoreThemeCategoryFactory, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)"]))], []),
        set(fld(this, f_transformInfoInterface), l_transformInfoInterface)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getRootInstance, [],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcRootStoreThemeCategoryPropertiesFactory', [fld(this, f_transformInfoInterface)])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_categoryPropertiesFactoryInterface, 0]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getRootInstance()", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getRootInstance, [l_categoryAbPath],
    [nop,
        try([
            local(l_level, scall('JcCategoryUtil', jm_getPathLevel, [l_categoryAbPath])),
            local(l_categoryPropertiesFactoryInterface, new('JcRootStoreThemeCategoryPropertiesFactory', [fld(this, f_transformInfoInterface), l_categoryAbPath])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getRootInstance(String)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getRootInstanceFromNode, [l_node],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcRootStoreThemeCategoryPropertiesFactory', [fld(this, f_transformInfoInterface), l_node])),
            local(l_categoryPath, new('JcAbPath', [scall('JcCategoryUtil', jm_getNameFromNode, [l_node]), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
            local(l_level, scall('JcCategoryUtil', jm_getPathLevel, [l_categoryPath])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_node, l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getRootInstance(node)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance, [l_categoryPath, l_level],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2, jm_getInstance__3], [['T', 'I'], ['L:JcNode', 'I'], ['L:JcHashMap', 'I']], [l_categoryPath, l_level]))]).

jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance__1, [l_categoryPath, l_level],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryPath])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(String, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPath],
    [ret(overload(this, [jm_getInstance__1, jm_getInstance__2, jm_getInstance__3], [['L:JcCategoryInterface', 'L:JcCategoryInterface', 'T'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcNode'], ['L:JcCategoryInterface', 'L:JcCategoryInterface', 'L:JcHashMap']], [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPath]))]).

jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance__1, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPath],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryPath])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface , String, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance__2, [l_node, l_level],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_node])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(Node, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance__2, [l_rootCategoryInterface, l_parentCategoryInterface, l_node],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_node])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance__3, [l_categoryPropertiesHashMap, l_level],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryPropertiesHashMap])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_categoryPropertiesFactoryInterface, l_level]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(HashMap)", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcStoreThemeCategoryFactory', i, jm_getInstance__3, [l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap],
    [nop,
        try([
            local(l_categoryPropertiesFactoryInterface, new('JcCategoryPropertiesFactory', [l_categoryPropertiesHashMap])),
            ret(new('JcStoreThemeCategory', [fld(this, f_transformInfoInterface), l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", l_e]))], []),
            ret(null)])], none)]).

