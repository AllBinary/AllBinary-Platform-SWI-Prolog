% Generated Code Do Not Modify

jclass('JcShippingAddressHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcShippingAddressHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcShippingAddressHelperFactory', 'CLASSNAME'), "admin.taghelpers.ShippingAddressHelper"),
        set(sf('JcShippingAddressHelperFactory', 'FACTORYNAME'), "ShippingAddressHelperFactory")]).

    
jmethod('JcShippingAddressHelperFactory', s, jnew, [],
    [ret(alloc('JcShippingAddressHelperFactory', jinit_JcShippingAddressHelperFactory, [], false))]).

jmethod('JcShippingAddressHelperFactory', i, jinit_JcShippingAddressHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcShippingAddressHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcShippingAddressHelperFactory', 'FACTORYNAME'), sf('JcShippingAddressHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

