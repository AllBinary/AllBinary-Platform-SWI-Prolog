% Generated Code Do Not Modify

jclass('JcStoreFrontUsersStatisticsView', 'JObject', ['JcDomNodeInterface'], [f_storeFrontUsersStatisticsInterface = null], [], 'org.allbinary.business.context.modules.storefront.statistics.users', class).

jmethod('JcStoreFrontUsersStatisticsView', s, jclinit, [],
    [nop]).

    
jmethod('JcStoreFrontUsersStatisticsView', s, jnew, [l_storeFrontUsersStatisticsInterface],
    [ret(alloc('JcStoreFrontUsersStatisticsView', jinit_JcStoreFrontUsersStatisticsView, [l_storeFrontUsersStatisticsInterface], false))]).

jmethod('JcStoreFrontUsersStatisticsView', i, jinit_JcStoreFrontUsersStatisticsView, [l_storeFrontUsersStatisticsInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_storeFrontUsersStatisticsInterface), l_storeFrontUsersStatisticsInterface)]).

    
jmethod('JcStoreFrontUsersStatisticsView', i, jm_toXmlNode, [l_document],
    [nop,
        local(l_hashMap, send(fld(this, f_storeFrontUsersStatisticsInterface), jm_toHashMap, [])),
        local(l_node, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, fld(scall('JcStoreFrontUsersStatisticsData', jm_getInstance, []), f_NAME), l_hashMap])),
        ret(l_node)]).

