% Generated Code Do Not Modify

jclass('JcStoreFrontInventoryStatisticsView', 'JObject', ['JcDomNodeInterface'], [f_storeFrontInventoryStatisticsInterface = null], [], 'org.allbinary.business.context.modules.storefront.statistics.inventory', class).

jmethod('JcStoreFrontInventoryStatisticsView', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontInventoryStatisticsView', s, jnew, [l_storeFrontInventoryStatisticsInterface],
    [ret(alloc('JcStoreFrontInventoryStatisticsView', jinit_JcStoreFrontInventoryStatisticsView, [l_storeFrontInventoryStatisticsInterface], false))]).

jmethod('JcStoreFrontInventoryStatisticsView', i, jinit_JcStoreFrontInventoryStatisticsView, [l_storeFrontInventoryStatisticsInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeFrontInventoryStatisticsInterface), l_storeFrontInventoryStatisticsInterface)]).

    
jmethod('JcStoreFrontInventoryStatisticsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(fld(this, f_storeFrontInventoryStatisticsInterface), jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcStoreFrontInventoryStatisticsData', jm_getInstance, []), f_NAME), l_hashMap])),
        ret(l_node)]).

