% Generated Code Do Not Modify

jclass('JcBasketHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasketHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasketHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasketHelper"),
        set(sf('JcBasketHelperFactory', 'FACTORYNAME'), "BasketHelperFactory")]).

    
jmethod('JcBasketHelperFactory', s, jnew, [],
    [ret(alloc('JcBasketHelperFactory', jinit_JcBasketHelperFactory, [], false))]).

jmethod('JcBasketHelperFactory', i, jinit_JcBasketHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasketHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasketHelperFactory', 'FACTORYNAME'), sf('JcBasketHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

