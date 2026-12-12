% Generated Code Do Not Modify

jclass('JcStoreFrontFactory', 'JObject', [], [], [], 'org.allbinary.business.context.modules.storefront', class).

jmethod('JcStoreFrontFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontFactory', jinit_JcStoreFrontFactory, [], false))]).

jmethod('JcStoreFrontFactory', i, jinit_JcStoreFrontFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreFrontFactory', s, jm_getInstance, [l_storeName],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_storeFronts, send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, [])),
            ret(send(l_storeFronts, jm_getStoreFrontInterface, [l_storeName]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "StoreFrontFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

