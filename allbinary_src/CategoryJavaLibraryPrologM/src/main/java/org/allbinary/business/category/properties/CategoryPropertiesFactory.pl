% Generated Code Do Not Modify

jclass('JcCategoryPropertiesFactory', 'JObject', ['JcCategoryPropertiesFactoryInterface'], [f_logUtil = null, f_categoryPropertiesInterface = null], [], 'org.allbinary.business.category.properties', class).

jmethod('JcCategoryPropertiesFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryPropertiesFactory', s, jnew, [l_name],
    [ret(alloc('JcCategoryPropertiesFactory', jinit_JcCategoryPropertiesFactory, [l_name], false))]).

jmethod('JcCategoryPropertiesFactory', i, jinit_JcCategoryPropertiesFactory, [l_name],
    [ret(overload(this, [jinit_JcCategoryPropertiesFactory__1, jinit_JcCategoryPropertiesFactory__2, jinit_JcCategoryPropertiesFactory__3], [['T'], ['L:JcNode'], ['L:JcHashMap']], [l_name]))]).

jmethod('JcCategoryPropertiesFactory', i, jinit_JcCategoryPropertiesFactory__1, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcCategoryProperties', [l_name]))]).

    
jmethod('JcCategoryPropertiesFactory', i, jinit_JcCategoryPropertiesFactory__2, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcCategoryProperties', [l_node]))]).

    
jmethod('JcCategoryPropertiesFactory', i, jinit_JcCategoryPropertiesFactory__3, [l_categoryPropertiesHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_categoryPropertiesInterface), new('JcCategoryProperties', [l_categoryPropertiesHashMap]))]).

    
jmethod('JcCategoryPropertiesFactory', i, jm_getInstance, [],
    [nop,
        try([
            ret(fld(this, f_categoryPropertiesInterface))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

