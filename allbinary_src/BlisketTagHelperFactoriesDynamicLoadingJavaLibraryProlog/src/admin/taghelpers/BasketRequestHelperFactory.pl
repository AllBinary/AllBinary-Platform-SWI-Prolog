% Generated Code Do Not Modify

jclass('JcBasketRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasketRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasketRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasketRequestHelper"),
        set(sf('JcBasketRequestHelperFactory', 'FACTORYNAME'), "BasketRequestHelperFactory")]).

    
jmethod('JcBasketRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcBasketRequestHelperFactory', jinit_JcBasketRequestHelperFactory, [], false))]).

jmethod('JcBasketRequestHelperFactory', i, jinit_JcBasketRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasketRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasketRequestHelperFactory', 'FACTORYNAME'), sf('JcBasketRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

