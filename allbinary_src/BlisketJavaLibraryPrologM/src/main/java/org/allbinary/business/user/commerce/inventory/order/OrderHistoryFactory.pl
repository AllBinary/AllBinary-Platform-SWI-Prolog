% Generated Code Do Not Modify

jclass('JcOrderHistoryFactory', 'JObject', [], [f_logUtil = null], [], 'org.allbinary.business.user.commerce.inventory.order', class).

jmethod('JcOrderHistoryFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderHistoryFactory', s, jnew, [],
    [ret(alloc('JcOrderHistoryFactory', jinit_JcOrderHistoryFactory, [], false))]).

jmethod('JcOrderHistoryFactory', i, jinit_JcOrderHistoryFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcOrderHistoryFactory', s, jm_getInstance, [l_id],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            local(l_orderHistoryEntityInterface, new('JcOrderHistoryEntity', [])),
            ret(send(l_orderHistoryEntityInterface, jm_getOrder, [l_id]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "OrderHistoryFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

