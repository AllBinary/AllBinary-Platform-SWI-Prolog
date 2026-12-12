% Generated Code Do Not Modify

jclass('JcRealTimeStoreFrontStatisticsView', 'JObject', ['JcDomNodeInterface'], [f_storeFrontStatisticsInterface = null, f_userRole = null], [], 'org.allbinary.business.context.modules.storefront.statistics', class).

jmethod('JcRealTimeStoreFrontStatisticsView', s, jclinit, [],
    [nop]).

    
jmethod('JcRealTimeStoreFrontStatisticsView', s, jnew, [l_storeFrontStatisticsInterface, l_userRole],
    [ret(alloc('JcRealTimeStoreFrontStatisticsView', jinit_JcRealTimeStoreFrontStatisticsView, [l_storeFrontStatisticsInterface, l_userRole], false))]).

jmethod('JcRealTimeStoreFrontStatisticsView', i, jinit_JcRealTimeStoreFrontStatisticsView, [l_storeFrontStatisticsInterface, l_userRole],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeFrontStatisticsInterface), l_storeFrontStatisticsInterface),
        set(fld(this, f_userRole), l_userRole)]).

    
jmethod('JcRealTimeStoreFrontStatisticsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_node, send(l_document, jm_createElement, [fld(scall('JcStoreFrontStatisticsData', jm_getInstance, []), f_NAME)])),
        local(l_storeFrontAdvertisementsStatisticsInterface, send(fld(this, f_storeFrontStatisticsInterface), jm_getAdvertisements, [])),
        local(l_storeFrontAdvertisementsStatisticsDomNodeInterface, new('JcStoreFrontAdvertisementsStatisticsView', [l_storeFrontAdvertisementsStatisticsInterface])),
        do(send(l_node, jm_appendChild, [send(l_storeFrontAdvertisementsStatisticsDomNodeInterface, jm_toXmlNode, [l_document])])),
        local(l_storeFrontInventoryStatisticsInterface, send(fld(this, f_storeFrontStatisticsInterface), jm_getInventory, [])),
        local(l_storeFrontInventoryStatisticsDomNodeInterface, new('JcStoreFrontInventoryStatisticsView', [l_storeFrontInventoryStatisticsInterface])),
        do(send(l_node, jm_appendChild, [send(l_storeFrontInventoryStatisticsDomNodeInterface, jm_toXmlNode, [l_document])])),
        local(l_storeFrontOrdersHistoryStatisticsInterface, send(fld(this, f_storeFrontStatisticsInterface), jm_getOrders, [])),
        local(l_storeFrontOrdersHistoryStatisticsDomNodeInterface, new('JcStoreFrontOrdersHistoryStatisticsView', [l_storeFrontOrdersHistoryStatisticsInterface])),
        do(send(l_node, jm_appendChild, [send(l_storeFrontOrdersHistoryStatisticsDomNodeInterface, jm_toXmlNode, [l_document])])),
        if(eq(fld(this, f_userRole), fld(scall('JcUserRoleFactory', jm_getInstance, []), f_ADMINISTRATOR)), [
            local(l_storeFrontUsersStatisticsInterface, send(fld(this, f_storeFrontStatisticsInterface), jm_getUsers, [])),
            local(l_storeFrontUsersStatisticsDomNodeInterface, new('JcStoreFrontUsersStatisticsView', [l_storeFrontUsersStatisticsInterface])),
            do(send(l_node, jm_appendChild, [send(l_storeFrontUsersStatisticsDomNodeInterface, jm_toXmlNode, [l_document])]))], []),
        ret(l_node)]).

