% Generated Code Do Not Modify

jclass('JcOrderHistoryEntityFactory', 'JObject', [], [], [], 'org.allbinary.data.tables.user.commerce.inventory.order', class).

jmethod('JcOrderHistoryEntityFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderHistoryEntityFactory', s, jnew, [],
    [ret(alloc('JcOrderHistoryEntityFactory', jinit_JcOrderHistoryEntityFactory, [], false))]).

jmethod('JcOrderHistoryEntityFactory', i, jinit_JcOrderHistoryEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderHistoryEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcOrderHistoryEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "OrderHistoryEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

