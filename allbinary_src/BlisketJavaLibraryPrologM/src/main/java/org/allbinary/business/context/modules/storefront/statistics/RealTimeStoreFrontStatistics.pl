% Generated Code Do Not Modify

jclass('JcRealTimeStoreFrontStatistics', 'JObject', ['JcStoreFrontStatisticsInterface'], [f_storeFrontAdvertisementsStatisticsInterface = null, f_storeFrontUsersStatisticsInterface = null, f_storeFrontInventoryStatisticsInterface = null, f_storeFrontOrderHistoryStatisticsInterface = null], [], 'org.allbinary.business.context.modules.storefront.statistics', class).

jmethod('JcRealTimeStoreFrontStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcRealTimeStoreFrontStatistics', s, jnew, [l_storeFrontInterface],
    [ret(alloc('JcRealTimeStoreFrontStatistics', jinit_JcRealTimeStoreFrontStatistics, [l_storeFrontInterface], false))]).

jmethod('JcRealTimeStoreFrontStatistics', i, jinit_JcRealTimeStoreFrontStatistics, [l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeFrontAdvertisementsStatisticsInterface), new('JcStoreFrontAdvertisementsStatistics', [l_storeFrontInterface])),
        set(fld(this, f_storeFrontUsersStatisticsInterface), new('JcStoreFrontUsersStatistics', [l_storeFrontInterface])),
        set(fld(this, f_storeFrontInventoryStatisticsInterface), new('JcStoreFrontInventoryStatistics', [l_storeFrontInterface])),
        set(fld(this, f_storeFrontOrderHistoryStatisticsInterface), new('JcStoreFrontOrdersHistoryStatistics', [l_storeFrontInterface]))]).

    
jmethod('JcRealTimeStoreFrontStatistics', i, jm_getAdvertisements, [],
    [nop,
        ret(fld(this, f_storeFrontAdvertisementsStatisticsInterface))]).

    
jmethod('JcRealTimeStoreFrontStatistics', i, jm_getUsers, [],
    [nop,
        ret(fld(this, f_storeFrontUsersStatisticsInterface))]).

    
jmethod('JcRealTimeStoreFrontStatistics', i, jm_getInventory, [],
    [nop,
        ret(fld(this, f_storeFrontInventoryStatisticsInterface))]).

    
jmethod('JcRealTimeStoreFrontStatistics', i, jm_getOrders, [],
    [nop,
        ret(fld(this, f_storeFrontOrderHistoryStatisticsInterface))]).

