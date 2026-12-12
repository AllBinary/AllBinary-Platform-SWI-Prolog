% Generated Code Do Not Modify

jclass('JcBasketInterface', 'JObject', [], [], [], 'org.allbinary.business.user.commerce.inventory.basket', interface).

jmethod('JcBasketInterface', s, jclinit, [],
    [nop]).

    
jmethod('JcBasketInterface', i, jm_addItem, [l_id, l_num],
    [abstract('JcBasketInterface.addItem')]).

    
jmethod('JcBasketInterface', i, jm_removeItem, [l_id],
    [abstract('JcBasketInterface.removeItem')]).

    
jmethod('JcBasketInterface', i, jm_adjustItem, [l_id, l_num],
    [abstract('JcBasketInterface.adjustItem')]).

    
jmethod('JcBasketInterface', i, jm_getTotalWeight, [],
    [abstract('JcBasketInterface.getTotalWeight')]).

    
jmethod('JcBasketInterface', i, jm_getNumberOfItems, [],
    [abstract('JcBasketInterface.getNumberOfItems')]).

    
jmethod('JcBasketInterface', i, jm_getIds, [],
    [abstract('JcBasketInterface.getIds')]).

    
jmethod('JcBasketInterface', i, jm_getItems, [],
    [abstract('JcBasketInterface.getItems')]).

    
jmethod('JcBasketInterface', i, jm_getNumberOf, [l_product],
    [abstract('JcBasketInterface.getNumberOf')]).

    
jmethod('JcBasketInterface', i, jm_getSubTotal, [],
    [abstract('JcBasketInterface.getSubTotal')]).

