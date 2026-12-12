% Generated Code Do Not Modify

jclass('JcStoreFrontInventoryStatisticsData', 'JObject', [], [f_NAME = null, f_NUMBEROFITEMS = null, f_TOTALVALUE = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront.statistics.inventory', class).

jmethod('JcStoreFrontInventoryStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontInventoryStatisticsData', 'instance'), new('JcStoreFrontInventoryStatisticsData', []))]).

    
jmethod('JcStoreFrontInventoryStatisticsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontInventoryStatisticsData', 'instance'))]).

    
jmethod('JcStoreFrontInventoryStatisticsData', s, jnew, [],
    [ret(alloc('JcStoreFrontInventoryStatisticsData', jinit_JcStoreFrontInventoryStatisticsData, [], false))]).

jmethod('JcStoreFrontInventoryStatisticsData', i, jinit_JcStoreFrontInventoryStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STOREFRONT_INVENTORY_STATISTICS_NAME"),
        set(fld(this, f_NUMBEROFITEMS), "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"),
        set(fld(this, f_TOTALVALUE), "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE")]).

