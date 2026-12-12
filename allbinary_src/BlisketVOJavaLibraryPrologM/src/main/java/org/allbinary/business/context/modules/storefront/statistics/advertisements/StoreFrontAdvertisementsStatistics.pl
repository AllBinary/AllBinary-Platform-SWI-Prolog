% Generated Code Do Not Modify

jclass('JcStoreFrontAdvertisementsStatistics', 'JObject', ['JcStoreFrontAdvertisementsStatisticsInterface'], [], [], 'org.allbinary.business.context.modules.storefront.statistics.advertisements', class).

jmethod('JcStoreFrontAdvertisementsStatistics', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontAdvertisementsStatistics', s, jnew, [l_storeFrontInterface],
    [ret(alloc('JcStoreFrontAdvertisementsStatistics', jinit_JcStoreFrontAdvertisementsStatistics, [l_storeFrontInterface], false))]).

jmethod('JcStoreFrontAdvertisementsStatistics', i, jinit_JcStoreFrontAdvertisementsStatistics, [l_storeFrontInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreFrontAdvertisementsStatistics', i, jm_toHashMap, [],
    [nop,
        local(l_hashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        ret(l_hashMap)]).

    
jmethod('JcStoreFrontAdvertisementsStatistics', i, jm_toVector, [],
    [nop,
        ret(null)]).

    
jmethod('JcStoreFrontAdvertisementsStatistics', i, jm_getKey, [],
    [nop,
        ret(null)]).

