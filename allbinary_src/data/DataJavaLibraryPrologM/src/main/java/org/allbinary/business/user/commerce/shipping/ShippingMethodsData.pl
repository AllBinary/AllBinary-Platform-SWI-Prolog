% Generated Code Do Not Modify

jclass('JcShippingMethodsData', 'JObject', [], [], ['SHIPPINGMETHODSORDERSUMMARIES' = null, 'SHIPPINGMETHODORDERSUMMARY' = null, 'SHIPPINGMETHODS' = null, 'NAME' = null, 'SHIPPINGCOST' = null, 'TAXRATE' = null, 'SUBTOTAL' = null, 'TAX' = null, 'TOTAL' = null], 'org.allbinary.business.user.commerce.shipping', class).

jmethod('JcShippingMethodsData', s, jclinit, [],
    [nop,
        set(sf('JcShippingMethodsData', 'SHIPPINGMETHODSORDERSUMMARIES'), "SHIPPINGMETHODS_ORDERSUMMARIES"),
        set(sf('JcShippingMethodsData', 'SHIPPINGMETHODORDERSUMMARY'), "SHIPPINGMETHOD_ORDERSUMMARY"),
        set(sf('JcShippingMethodsData', 'SHIPPINGMETHODS'), "SHIPPINGMETHODS"),
        set(sf('JcShippingMethodsData', 'NAME'), "SHIPPINGMETHODS_NAME"),
        set(sf('JcShippingMethodsData', 'SHIPPINGCOST'), "SHIPPINGMETHOD_SHIPPINGCOST"),
        set(sf('JcShippingMethodsData', 'TAXRATE'), "SHIPPINGMETHOD_TAXRATE"),
        set(sf('JcShippingMethodsData', 'SUBTOTAL'), "SHIPPINGMETHOD_SUBTOTAL"),
        set(sf('JcShippingMethodsData', 'TAX'), "SHIPPINGMETHOD_TAX"),
        set(sf('JcShippingMethodsData', 'TOTAL'), "SHIPPINGMETHOD_TOTAL")]).

jmethod('JcShippingMethodsData', s, jnew, [],
    [ret(alloc('JcShippingMethodsData', jinit_JcShippingMethodsData, [], false))]).

jmethod('JcShippingMethodsData', i, jinit_JcShippingMethodsData, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

