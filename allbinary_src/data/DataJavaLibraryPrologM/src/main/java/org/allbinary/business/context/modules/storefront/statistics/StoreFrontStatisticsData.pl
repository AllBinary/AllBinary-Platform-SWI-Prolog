% Generated Code Do Not Modify

jclass('JcStoreFrontStatisticsData', 'JObject', [], [f_NAME = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront.statistics', class).

jmethod('JcStoreFrontStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontStatisticsData', 'instance'), new('JcStoreFrontStatisticsData', []))]).

    
jmethod('JcStoreFrontStatisticsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontStatisticsData', 'instance'))]).

    
jmethod('JcStoreFrontStatisticsData', s, jnew, [],
    [ret(alloc('JcStoreFrontStatisticsData', jinit_JcStoreFrontStatisticsData, [], false))]).

jmethod('JcStoreFrontStatisticsData', i, jinit_JcStoreFrontStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STOREFRONT_STATISTICS_NAME")]).

