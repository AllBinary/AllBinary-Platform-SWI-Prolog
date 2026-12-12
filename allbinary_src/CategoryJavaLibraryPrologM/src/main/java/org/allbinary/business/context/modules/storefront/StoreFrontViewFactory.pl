% Generated Code Do Not Modify

jclass('JcStoreFrontViewFactory', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.business.context.modules.storefront', class).

jmethod('JcStoreFrontViewFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontViewFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontViewFactory', jinit_JcStoreFrontViewFactory, [], false))]).

jmethod('JcStoreFrontViewFactory', i, jinit_JcStoreFrontViewFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcStoreFrontViewFactory', s, jm_getInstance, [l_storeName],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_storeFronts, send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, [])),
            ret(new('JcStoreFrontView', [send(l_storeFronts, jm_getStoreFrontInterface, [l_storeName])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "StoreFrontFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

