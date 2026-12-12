% Generated Code Do Not Modify

jclass('JcBasketData', 'JObject', [], [], ['BASKET' = null, 'NAME' = null, 'BASKETREVIEW' = null, 'TOTALWEIGHT' = null, 'ITEMTOTAL' = null, 'ITEMTOTALINBASKET' = null, 'SUBTOTAL' = null, 'ISEMPTY' = null, 'INSERT' = null, 'DELETE' = null, 'ADJUST' = null], 'org.allbinary.business.user.commerce.inventory.basket', class).

jmethod('JcBasketData', s, jclinit, [],
    [nop,
        set(sf('JcBasketData', 'BASKET'), "BASKET"),
        set(sf('JcBasketData', 'NAME'), "NAME"),
        set(sf('JcBasketData', 'BASKETREVIEW'), "BASKET_REVIEW"),
        set(sf('JcBasketData', 'TOTALWEIGHT'), "BASKET_TOTALWEIGTH"),
        set(sf('JcBasketData', 'ITEMTOTAL'), "BASKET_ITEMTOTAL"),
        set(sf('JcBasketData', 'ITEMTOTALINBASKET'), "BASKET_ITEMTOTALINBASKET"),
        set(sf('JcBasketData', 'SUBTOTAL'), "BASKET_SUBTOTAL"),
        set(sf('JcBasketData', 'ISEMPTY'), "BASKET_ISEMPTY"),
        set(sf('JcBasketData', 'INSERT'), "BASKET_INSERT"),
        set(sf('JcBasketData', 'DELETE'), "BASKET_DELETE"),
        set(sf('JcBasketData', 'ADJUST'), "BASKET_ADJUST")]).

    
jmethod('JcBasketData', s, jnew, [],
    [ret(alloc('JcBasketData', jinit_JcBasketData, [], false))]).

jmethod('JcBasketData', i, jinit_JcBasketData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

