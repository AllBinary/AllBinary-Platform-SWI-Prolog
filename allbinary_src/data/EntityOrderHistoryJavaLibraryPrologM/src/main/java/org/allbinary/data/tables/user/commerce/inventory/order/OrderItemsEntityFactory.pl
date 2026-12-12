% Generated Code Do Not Modify

jclass('JcOrderItemsEntityFactory', 'JObject', [], [], [], 'org.allbinary.data.tables.user.commerce.inventory.order', class).

jmethod('JcOrderItemsEntityFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderItemsEntityFactory', s, jnew, [],
    [ret(alloc('JcOrderItemsEntityFactory', jinit_JcOrderItemsEntityFactory, [], false))]).

jmethod('JcOrderItemsEntityFactory', i, jinit_JcOrderItemsEntityFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderItemsEntityFactory', s, jm_getInstance, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        try([
            ret(new('JcOrderItemsEntity', []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_ENTITYFACTORYERROR)]), [
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), "OrderItemsEntityFactory", fld(l_commonStrings, f_GET_INSTANCE), l_e]))], []),
            ret(null)])], none)]).

