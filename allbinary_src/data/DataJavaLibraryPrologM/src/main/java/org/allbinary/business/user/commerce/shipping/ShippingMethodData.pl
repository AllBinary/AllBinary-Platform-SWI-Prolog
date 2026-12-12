% Generated Code Do Not Modify

jclass('JcShippingMethodData', 'JObject', [], [], ['DESCRIPTION' = null, 'DEFAULT' = null, 'NAME' = null, 'GROUP' = null, 'COST' = null], 'org.allbinary.business.user.commerce.shipping', class).

jmethod('JcShippingMethodData', s, jclinit, [],
    [nop,
        set(sf('JcShippingMethodData', 'DESCRIPTION'), "SHIPPINGMETHOD_DESCRIPTION"),
        set(sf('JcShippingMethodData', 'DEFAULT'), "SHIPPINGMETHOD_DEFAULT"),
        set(sf('JcShippingMethodData', 'NAME'), "SHIPPINGMETHOD_NAME"),
        set(sf('JcShippingMethodData', 'GROUP'), "SHIPPINGMETHOD_GROUP"),
        set(sf('JcShippingMethodData', 'COST'), "SHIPPINGMETHOD_COST")]).

    
jmethod('JcShippingMethodData', s, jnew, [],
    [ret(alloc('JcShippingMethodData', jinit_JcShippingMethodData, [], false))]).

jmethod('JcShippingMethodData', i, jinit_JcShippingMethodData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

