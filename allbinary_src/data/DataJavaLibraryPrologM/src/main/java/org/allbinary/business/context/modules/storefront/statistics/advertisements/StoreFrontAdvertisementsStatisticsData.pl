% Generated Code Do Not Modify

jclass('JcStoreFrontAdvertisementsStatisticsData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront.statistics.advertisements', class).

jmethod('JcStoreFrontAdvertisementsStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontAdvertisementsStatisticsData', 'instance'), new('JcStoreFrontAdvertisementsStatisticsData', []))]).

    
jmethod('JcStoreFrontAdvertisementsStatisticsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontAdvertisementsStatisticsData', 'instance'))]).

    
jmethod('JcStoreFrontAdvertisementsStatisticsData', s, jnew, [],
    [ret(alloc('JcStoreFrontAdvertisementsStatisticsData', jinit_JcStoreFrontAdvertisementsStatisticsData, [], false))]).

jmethod('JcStoreFrontAdvertisementsStatisticsData', i, jinit_JcStoreFrontAdvertisementsStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME")]).

