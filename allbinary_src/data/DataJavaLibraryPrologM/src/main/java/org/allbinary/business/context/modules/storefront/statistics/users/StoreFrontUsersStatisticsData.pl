% Generated Code Do Not Modify

jclass('JcStoreFrontUsersStatisticsData', 'JObject', [], [f_NAME = null, f_NUMBEROFUSERS = null], ['instance' = null], 'org.allbinary.business.context.modules.storefront.statistics.users', class).

jmethod('JcStoreFrontUsersStatisticsData', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontUsersStatisticsData', 'instance'), new('JcStoreFrontUsersStatisticsData', []))]).

    
jmethod('JcStoreFrontUsersStatisticsData', s, jnew, [],
    [ret(alloc('JcStoreFrontUsersStatisticsData', jinit_JcStoreFrontUsersStatisticsData, [], false))]).

jmethod('JcStoreFrontUsersStatisticsData', i, jinit_JcStoreFrontUsersStatisticsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "STOREFRONT_USERS_STATISTICS_NAME"),
        set(fld(this, f_NUMBEROFUSERS), "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS")]).

    
jmethod('JcStoreFrontUsersStatisticsData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcStoreFrontUsersStatisticsData', 'instance'))]).

