% Generated Code Do Not Modify

jclass('JcStoreFrontOrdersHistoryStatisticsView', 'JObject', ['JcDomNodeInterface'], [f_storeFrontOrdersHistoryStatisticsInterface = null], [], 'org.allbinary.business.context.modules.storefront.statistics.orders.history', class).

jmethod('JcStoreFrontOrdersHistoryStatisticsView', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontOrdersHistoryStatisticsView', s, jnew, [l_storeFrontOrdersHistoryStatisticsInterface],
    [ret(alloc('JcStoreFrontOrdersHistoryStatisticsView', jinit_JcStoreFrontOrdersHistoryStatisticsView, [l_storeFrontOrdersHistoryStatisticsInterface], false))]).

jmethod('JcStoreFrontOrdersHistoryStatisticsView', i, jinit_JcStoreFrontOrdersHistoryStatisticsView, [l_storeFrontOrdersHistoryStatisticsInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeFrontOrdersHistoryStatisticsInterface), l_storeFrontOrdersHistoryStatisticsInterface)]).

    
jmethod('JcStoreFrontOrdersHistoryStatisticsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(fld(this, f_storeFrontOrdersHistoryStatisticsInterface), jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcStoreFrontOrdersHistoryStatisticsData', jm_getInstance, []), f_NAME), l_hashMap])),
        ret(l_node)]).

