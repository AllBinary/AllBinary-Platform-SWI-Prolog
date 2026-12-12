% Generated Code Do Not Modify

jclass('JcCategoryLoaderFactory', 'JObject', [], [], [], 'org.allbinary.data.tree.category', class).

jmethod('JcCategoryLoaderFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryLoaderFactory', s, jnew, [],
    [ret(alloc('JcCategoryLoaderFactory', jinit_JcCategoryLoaderFactory, [], false))]).

jmethod('JcCategoryLoaderFactory', i, jinit_JcCategoryLoaderFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCategoryLoaderFactory', s, jm_getInstance, [l_categoryFactoryInterface],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcCategoryLoader', [l_categoryFactoryInterface]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "CategoryNodeFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

