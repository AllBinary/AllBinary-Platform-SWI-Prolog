% Generated Code Do Not Modify

jclass('JcAffiliateSalesEntityFactory', 'JObject', [], [], ['CLASSNAME' = null], 'org.allbinary.data.tables.advertisement.sales', class).

jmethod('JcAffiliateSalesEntityFactory', s, jclinit, [],
    [nop,
        set(sf('JcAffiliateSalesEntityFactory', 'CLASSNAME'), "org.allbinary.data.tables.AffiliatesSalesEntity")]).

    
jmethod('JcAffiliateSalesEntityFactory', s, jnew, [],
    [ret(alloc('JcAffiliateSalesEntityFactory', jinit_JcAffiliateSalesEntityFactory, [], false))]).

jmethod('JcAffiliateSalesEntityFactory', i, jinit_JcAffiliateSalesEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAffiliateSalesEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcAffiliateSalesEntity', []))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "AffiliateEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

