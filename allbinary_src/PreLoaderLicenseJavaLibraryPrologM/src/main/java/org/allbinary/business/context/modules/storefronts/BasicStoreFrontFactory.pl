% Generated Code Do Not Modify

jclass('JcBasicStoreFrontFactory', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.business.context.modules.storefronts', class).

jmethod('JcBasicStoreFrontFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicStoreFrontFactory', 'instance'), new('JcBasicStoreFrontFactory', []))]).

    
jmethod('JcBasicStoreFrontFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicStoreFrontFactory', 'instance'))]).

    
jmethod('JcBasicStoreFrontFactory', s, jnew, [],
    [ret(alloc('JcBasicStoreFrontFactory', jinit_JcBasicStoreFrontFactory, [], false))]).

jmethod('JcBasicStoreFrontFactory', i, jinit_JcBasicStoreFrontFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicStoreFrontFactory', i, jm_getInstance, [l_storeName],
    [nop,
        try([
            local(l_storeFronts, new('JcBasicStoreFrontsEntity', [])),
            ret(send(l_storeFronts, jm_getStoreFrontInterface, [l_storeName]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

