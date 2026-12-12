% Generated Code Do Not Modify

jclass('JcStoreFrontOrdersStatisticsData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront.statistics.orders', class).

jmethod('JcStoreFrontOrdersStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontOrdersStatisticsData', 'instance'), new('JcStoreFrontOrdersStatisticsData', []))]).

    
jmethod('JcStoreFrontOrdersStatisticsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontOrdersStatisticsData', 'instance'))]).

    
jmethod('JcStoreFrontOrdersStatisticsData', s, jnew, [],
    [ret(alloc('JcStoreFrontOrdersStatisticsData', jinit_JcStoreFrontOrdersStatisticsData, [], false))]).

jmethod('JcStoreFrontOrdersStatisticsData', i, jinit_JcStoreFrontOrdersStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STOREFRONT_ORDERS_STATISTICS_NAME")]).

