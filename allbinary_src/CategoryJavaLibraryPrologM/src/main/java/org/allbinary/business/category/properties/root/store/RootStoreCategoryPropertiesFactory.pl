% Generated Code Do Not Modify

jclass('JcRootStoreCategoryPropertiesFactory', 'JObject', ['JcCategoryPropertiesFactoryInterface'], [f_logUtil = null, f_categoryPropertiesInterface = null], [], 'org.allbinary.business.category.properties.root.store', class).

jmethod('JcRootStoreCategoryPropertiesFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcRootStoreCategoryPropertiesFactory', s, jnew, [l_transformInfoInterface],
    [ret(alloc('JcRootStoreCategoryPropertiesFactory', jinit_JcRootStoreCategoryPropertiesFactory, [l_transformInfoInterface], false))]).

jmethod('JcRootStoreCategoryPropertiesFactory', i, jinit_JcRootStoreCategoryPropertiesFactory, [l_transformInfoInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreCategoryProperties', [l_transformInfoInterface]))]).

    
jmethod('JcRootStoreCategoryPropertiesFactory', s, jnew, [l_transformInfoInterface, l_abPath],
    [ret(alloc('JcRootStoreCategoryPropertiesFactory', jinit_JcRootStoreCategoryPropertiesFactory, [l_transformInfoInterface, l_abPath], false))]).

jmethod('JcRootStoreCategoryPropertiesFactory', i, jinit_JcRootStoreCategoryPropertiesFactory, [l_transformInfoInterface, l_abPath],
    [ret(overload(this, [jinit_JcRootStoreCategoryPropertiesFactory__1, jinit_JcRootStoreCategoryPropertiesFactory__2, jinit_JcRootStoreCategoryPropertiesFactory__3], [['L:JcTransformInfoInterface', 'L:JcAbPath'], ['L:JcTransformInfoInterface', 'L:JcNode'], ['L:JcTransformInfoInterface', 'L:JcHashMap']], [l_transformInfoInterface, l_abPath]))]).

jmethod('JcRootStoreCategoryPropertiesFactory', i, jinit_JcRootStoreCategoryPropertiesFactory__1, [l_transformInfoInterface, l_abPath],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreCategoryProperties', [l_transformInfoInterface, l_abPath]))]).

    
jmethod('JcRootStoreCategoryPropertiesFactory', i, jinit_JcRootStoreCategoryPropertiesFactory__2, [l_transformInfoInterface, l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreCategoryProperties', [l_transformInfoInterface, l_node]))]).

    
jmethod('JcRootStoreCategoryPropertiesFactory', i, jinit_JcRootStoreCategoryPropertiesFactory__3, [l_transformInfoInterface, l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcRootStoreCategoryProperties', [l_transformInfoInterface, l_categoryPropertiesHashMap]))]).

    
jmethod('JcRootStoreCategoryPropertiesFactory', i, jm_getInstance, [],
    [nop,
        try([
            ret(fld(this, f_categoryPropertiesInterface))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

