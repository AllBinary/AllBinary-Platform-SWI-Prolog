% Generated Code Do Not Modify

jclass('JcRootStoreThemeCategoryPropertiesFactory', 'JObject', ['JcCategoryPropertiesFactoryInterface'], [f_logUtil = null, f_categoryPropertiesInterface = null], [], 'org.allbinary.business.category.properties.root.store.theme', class).

jmethod('JcRootStoreThemeCategoryPropertiesFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcRootStoreThemeCategoryPropertiesFactory', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcRootStoreThemeCategoryPropertiesFactory', jinit_JcRootStoreThemeCategoryPropertiesFactory, [l_transformInfoInterface], false))]).

jmethod('JcRootStoreThemeCategoryPropertiesFactory', i, jinit_JcRootStoreThemeCategoryPropertiesFactory, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreThemeCategoryProperties', [l_transformInfoInterface]))]).

    
jmethod('JcRootStoreThemeCategoryPropertiesFactory', s, jnew, [l_transformInfoInterface, l_abPath],
    [ret(alloc('JcRootStoreThemeCategoryPropertiesFactory', jinit_JcRootStoreThemeCategoryPropertiesFactory, [l_transformInfoInterface, l_abPath], false))]).

jmethod('JcRootStoreThemeCategoryPropertiesFactory', i, jinit_JcRootStoreThemeCategoryPropertiesFactory, [l_transformInfoInterface, l_abPath],
    [ret(overload(this, [jinit_JcRootStoreThemeCategoryPropertiesFactory__1, jinit_JcRootStoreThemeCategoryPropertiesFactory__2, jinit_JcRootStoreThemeCategoryPropertiesFactory__3], [['L:JcTransformInfoInterface', 'L:JcAbPath'], ['L:JcTransformInfoInterface', 'L:JcNode'], ['L:JcTransformInfoInterface', 'L:JcHashMap']], [l_transformInfoInterface, l_abPath]))]).

jmethod('JcRootStoreThemeCategoryPropertiesFactory', i, jinit_JcRootStoreThemeCategoryPropertiesFactory__1, [l_transformInfoInterface, l_abPath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreThemeCategoryProperties', [l_transformInfoInterface, l_abPath]))]).

    
jmethod('JcRootStoreThemeCategoryPropertiesFactory', i, jinit_JcRootStoreThemeCategoryPropertiesFactory__2, [l_transformInfoInterface, l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreThemeCategoryProperties', [l_transformInfoInterface, l_node]))]).

    
jmethod('JcRootStoreThemeCategoryPropertiesFactory', i, jinit_JcRootStoreThemeCategoryPropertiesFactory__3, [l_transformInfoInterface, l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreThemeCategoryProperties', [l_transformInfoInterface, l_categoryPropertiesHashMap]))]).

    
jmethod('JcRootStoreThemeCategoryPropertiesFactory', i, jm_getInstance, [],
    [nop,
        try([
            ret(fld(this, f_categoryPropertiesInterface))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

