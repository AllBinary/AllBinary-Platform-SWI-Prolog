% Generated Code Do Not Modify

jclass('JcOrderProcessorUtil', 'JObject', [], [f_ORDER_PROCESSED = null], ['instance' = null], 'org.allbinary.business.user.commerce.inventory.order', class).

jmethod('JcOrderProcessorUtil', s, jclinit, [],
    [nop,
        set(sf('JcOrderProcessorUtil', 'instance'), new('JcOrderProcessorUtil', []))]).

jmethod('JcOrderProcessorUtil', s, jnew, [],
    [ret(alloc('JcOrderProcessorUtil', jinit_JcOrderProcessorUtil, [], false))]).

jmethod('JcOrderProcessorUtil', i, jinit_JcOrderProcessorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ORDER_PROCESSED), "Order Processed")]).

    
jmethod('JcOrderProcessorUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOrderProcessorUtil', 'instance'))]).

    
jmethod('JcOrderProcessorUtil', i, jm_process, [l_userName, l_order],
    [nop,
        local(l_orderItems, new('JcOrderItemsEntity', [])),
        local(l_orderHistory, new('JcOrderHistoryEntity', [])),
        do(send(l_order, jm_setId, [send(new('JcOrderIdGenerator', []), jm_getNext, [])])),
        do(send(l_orderItems, jm_insert, [l_userName, l_order])),
        do(send(l_orderHistory, jm_insert, [l_userName, l_order])),
        ret(fld(this, f_ORDER_PROCESSED))]).

