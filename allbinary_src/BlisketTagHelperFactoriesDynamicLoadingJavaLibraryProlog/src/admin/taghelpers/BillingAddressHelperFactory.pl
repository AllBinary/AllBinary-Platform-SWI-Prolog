% Generated Code Do Not Modify

jclass('JcBillingAddressHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBillingAddressHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBillingAddressHelperFactory', 'CLASSNAME'), "admin.taghelpers.BillingAddressHelper"),
        set(sf('JcBillingAddressHelperFactory', 'FACTORYNAME'), "BillingAddressHelperFactory")]).

    
jmethod('JcBillingAddressHelperFactory', s, jnew, [],
    [ret(alloc('JcBillingAddressHelperFactory', jinit_JcBillingAddressHelperFactory, [], false))]).

jmethod('JcBillingAddressHelperFactory', i, jinit_JcBillingAddressHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBillingAddressHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBillingAddressHelperFactory', 'FACTORYNAME'), sf('JcBillingAddressHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

