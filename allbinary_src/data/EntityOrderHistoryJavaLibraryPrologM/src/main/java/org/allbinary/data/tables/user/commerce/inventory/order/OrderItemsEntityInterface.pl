% Generated Code Do Not Modify

jclass('JcOrderItemsEntityInterface', 'JObject', ['JcBasicDataTableInterface'], [], [], 'org.allbinary.data.tables.user.commerce.inventory.order', interface).

jmethod('JcOrderItemsEntityInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcOrderItemsEntityInterface', i, jm_setStatus, [l_orderId, l_groupId, l_status],
    [abstract('JcOrderItemsEntityInterface.setStatus')]).

    
jmethod('JcOrderItemsEntityInterface', i, jm_isEverythingShipped, [l_orderId],
    [abstract('JcOrderItemsEntityInterface.isEverythingShipped')]).

    
jmethod('JcOrderItemsEntityInterface', i, jm_getBasketReview, [l_orderId],
    [abstract('JcOrderItemsEntityInterface.getBasketReview')]).

    
jmethod('JcOrderItemsEntityInterface', i, jm_insert, [l_userName, l_order],
    [abstract('JcOrderItemsEntityInterface.insert')]).

    
jmethod('JcOrderItemsEntityInterface', i, jm_insert, [l_values],
    [abstract('JcOrderItemsEntityInterface.insert')]).

