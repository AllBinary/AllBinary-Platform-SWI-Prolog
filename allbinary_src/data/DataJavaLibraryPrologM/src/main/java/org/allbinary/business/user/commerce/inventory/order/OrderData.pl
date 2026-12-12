% Generated Code Do Not Modify

jclass('JcOrderData', 'JObject', [], [], ['ORDERS' = null, 'ORDER' = null, 'ID' = null, 'CUSTOMERCOMMENT' = null, 'CUSTOMERCANCELCOMMENT' = null, 'STORECOMMENT' = null, 'STORECANCELCOMMENT' = null], 'org.allbinary.business.user.commerce.inventory.order', class).

jmethod('JcOrderData', s, jclinit, [],
    [nop,
        set(sf('JcOrderData', 'ORDERS'), "ORDERS"),
        set(sf('JcOrderData', 'ORDER'), "ORDER"),
        set(sf('JcOrderData', 'ID'), "ORDER_ID"),
        set(sf('JcOrderData', 'CUSTOMERCOMMENT'), "ORDER_CUSTOMER_COMMENT"),
        set(sf('JcOrderData', 'CUSTOMERCANCELCOMMENT'), "ORDER_CUSTOMER_CANCEL_COMMENT"),
        set(sf('JcOrderData', 'STORECOMMENT'), "ORDER_STORE_COMMENT"),
        set(sf('JcOrderData', 'STORECANCELCOMMENT'), "ORDER_STORE_CANCEL_COMMENT")]).

jmethod('JcOrderData', s, jnew, [],
    [ret(alloc('JcOrderData', jinit_JcOrderData, [], false))]).

jmethod('JcOrderData', i, jinit_JcOrderData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

