% Generated Code Do Not Modify

jclass('JcShippingHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcShippingHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcShippingHelperFactory', 'CLASSNAME'), "admin.taghelpers.ShippingHelper"),
        set(sf('JcShippingHelperFactory', 'FACTORYNAME'), "ShippingHelperFactory")]).

    
jmethod('JcShippingHelperFactory', s, jnew, [],
    [ret(alloc('JcShippingHelperFactory', jinit_JcShippingHelperFactory, [], false))]).

jmethod('JcShippingHelperFactory', i, jinit_JcShippingHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcShippingHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcShippingHelperFactory', 'FACTORYNAME'), sf('JcShippingHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

