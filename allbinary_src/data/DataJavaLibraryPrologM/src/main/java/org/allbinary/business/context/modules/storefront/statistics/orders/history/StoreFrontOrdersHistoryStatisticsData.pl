% Generated Code Do Not Modify

jclass('JcStoreFrontOrdersHistoryStatisticsData', 'JObject', [], [f_NAME = null, f_NUMBEROFORDERS = null, f_SUBTOTAL = null, f_SHIPPINGCOST = null, f_TAXES = null, f_TOTAL = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront.statistics.orders.history', class).

jmethod('JcStoreFrontOrdersHistoryStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontOrdersHistoryStatisticsData', 'instance'), new('JcStoreFrontOrdersHistoryStatisticsData', []))]).

    
jmethod('JcStoreFrontOrdersHistoryStatisticsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontOrdersHistoryStatisticsData', 'instance'))]).

    
jmethod('JcStoreFrontOrdersHistoryStatisticsData', s, jnew, [],
    [ret(alloc('JcStoreFrontOrdersHistoryStatisticsData', jinit_JcStoreFrontOrdersHistoryStatisticsData, [], false))]).

jmethod('JcStoreFrontOrdersHistoryStatisticsData', i, jinit_JcStoreFrontOrdersHistoryStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"),
        set(fld(this, f_NUMBEROFORDERS), "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"),
        set(fld(this, f_SUBTOTAL), "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"),
        set(fld(this, f_SHIPPINGCOST), "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"),
        set(fld(this, f_TAXES), "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"),
        set(fld(this, f_TOTAL), "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL")]).

