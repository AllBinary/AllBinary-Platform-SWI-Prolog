% Generated Code Do Not Modify

jclass('JcStoreFrontOrdersHistoryStatistics', 'JObject', ['JcStoreFrontOrdersHistoryStatisticsInterface'], [f_numberOfOrdersLong = null, f_subTotalMoney = null, f_shippingCostMoney = null, f_taxesMoney = null, f_totalMoney = null], [], 'org.allbinary.business.context.modules.storefront.statistics.orders.history', class).

jmethod('JcStoreFrontOrdersHistoryStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', s, jnew, [l_storeFrontInterface],
    [ret(alloc('JcStoreFrontOrdersHistoryStatistics', jinit_JcStoreFrontOrdersHistoryStatistics, [l_storeFrontInterface], false))]).

jmethod('JcStoreFrontOrdersHistoryStatistics', i, jinit_JcStoreFrontOrdersHistoryStatistics, [l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_subTotalMoney), new('JcMoney', [])),
        set(fld(this, f_shippingCostMoney), new('JcMoney', [])),
        set(fld(this, f_taxesMoney), new('JcMoney', [])),
        set(fld(this, f_totalMoney), new('JcMoney', [])),
        local(l_orderHistoryEntityInterface, scall('JcOrderHistoryEntityFactory', jm_getInstance, [])),
        local(l_orderHistoryInterfaceVector, send(l_orderHistoryEntityInterface, jm_getStoreOrders, [l_storeFrontInterface])),
        local(l_numberOfOrders, 0),
        local(l_orderHistoryInterface, null),
        local(l_size, send(l_orderHistoryInterfaceVector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_orderHistoryInterface, send(l_orderHistoryInterfaceVector, jm_get, [l_index])),
            set(l_numberOfOrders, bin(l, add, l_numberOfOrders, 1)),
            do(send(fld(this, f_subTotalMoney), jm_add, [send(l_orderHistoryInterface, jm_getSubTotal, [])])),
            do(send(fld(this, f_shippingCostMoney), jm_add, [send(l_orderHistoryInterface, jm_getShippingCost, [])])),
            do(send(fld(this, f_taxesMoney), jm_add, [send(l_orderHistoryInterface, jm_getTaxes, [])])),
            do(send(fld(this, f_totalMoney), jm_add, [send(l_orderHistoryInterface, jm_getTotal, [])]))]),
        set(fld(this, f_numberOfOrdersLong), l_numberOfOrders)]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_getNumberOfOrders, [],
    [nop,
        ret(fld(this, f_numberOfOrdersLong))]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_getSubTotal, [],
    [nop,
        ret(fld(this, f_subTotalMoney))]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_getShippingCost, [],
    [nop,
        ret(fld(this, f_shippingCostMoney))]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_getTaxes, [],
    [nop,
        ret(fld(this, f_taxesMoney))]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_getTotal, [],
    [nop,
        ret(fld(this, f_totalMoney))]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        local(l_storeFrontOrdersHistoryStatisticsData, scall('JcStoreFrontOrdersHistoryStatisticsData', jm_getInstance, [])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontOrdersHistoryStatisticsData, f_NUMBEROFORDERS), send(send(this, jm_getNumberOfOrders, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontOrdersHistoryStatisticsData, f_SUBTOTAL), send(send(this, jm_getSubTotal, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontOrdersHistoryStatisticsData, f_SHIPPINGCOST), send(send(this, jm_getShippingCost, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontOrdersHistoryStatisticsData, f_TAXES), send(send(this, jm_getTaxes, []), jm_toString, [])])),
        do(send(l_hashMap, jm_put, [fld(l_storeFrontOrdersHistoryStatisticsData, f_TOTAL), send(send(this, jm_getTotal, []), jm_toString, [])])),
        ret(l_hashMap)]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_toVector, [],
    [nop,
        ret(null)]).

    
jmethod('JcStoreFrontOrdersHistoryStatistics', i, jm_getKey, [],
    [nop,
        ret(null)]).

