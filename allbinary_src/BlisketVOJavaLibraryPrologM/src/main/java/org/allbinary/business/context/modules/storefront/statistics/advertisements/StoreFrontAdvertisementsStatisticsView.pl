% Generated Code Do Not Modify

jclass('JcStoreFrontAdvertisementsStatisticsView', 'JObject', ['JcDomNodeInterface'], [f_storeFrontAdvertisementsStatisticsInterface = null], [], 'org.allbinary.business.context.modules.storefront.statistics.advertisements', class).

jmethod('JcStoreFrontAdvertisementsStatisticsView', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontAdvertisementsStatisticsView', s, jnew, [l_storeFrontAdvertisementsStatisticsInterface],
    [ret(alloc('JcStoreFrontAdvertisementsStatisticsView', jinit_JcStoreFrontAdvertisementsStatisticsView, [l_storeFrontAdvertisementsStatisticsInterface], false))]).

jmethod('JcStoreFrontAdvertisementsStatisticsView', i, jinit_JcStoreFrontAdvertisementsStatisticsView, [l_storeFrontAdvertisementsStatisticsInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeFrontAdvertisementsStatisticsInterface), l_storeFrontAdvertisementsStatisticsInterface)]).

    
jmethod('JcStoreFrontAdvertisementsStatisticsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(fld(this, f_storeFrontAdvertisementsStatisticsInterface), jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcStoreFrontAdvertisementsStatisticsData', jm_getInstance, []), f_NAME), l_hashMap])),
        ret(l_node)]).

