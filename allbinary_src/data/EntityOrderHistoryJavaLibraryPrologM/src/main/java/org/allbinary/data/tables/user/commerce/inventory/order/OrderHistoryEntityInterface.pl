% Generated Code Do Not Modify

jclass('JcOrderHistoryEntityInterface', 'JObject', ['JcBasicDataTableInterface'], [], [], 'org.allbinary.data.tables.user.commerce.inventory.order', interface).

jmethod('JcOrderHistoryEntityInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_insert, [l_userName, l_order],
    [abstract('JcOrderHistoryEntityInterface.insert')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_setStatus, [l_orderId, l_status],
    [abstract('JcOrderHistoryEntityInterface.setStatus')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_setPaymentMethod, [l_orderId, l_status],
    [abstract('JcOrderHistoryEntityInterface.setPaymentMethod')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_getStoreOrders, [l_storeFrontInterface],
    [abstract('JcOrderHistoryEntityInterface.getStoreOrders')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_getOrders, [l_userName],
    [abstract('JcOrderHistoryEntityInterface.getOrders')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_getOrders, [l_status, l_fromDate, l_toDate],
    [abstract('JcOrderHistoryEntityInterface.getOrders')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_getOrder, [l_id],
    [abstract('JcOrderHistoryEntityInterface.getOrder')]).

    
jmethod('JcOrderHistoryEntityInterface', i, jm_update, [l_whereHashMap, l_orderHashMap],
    [abstract('JcOrderHistoryEntityInterface.update')]).

