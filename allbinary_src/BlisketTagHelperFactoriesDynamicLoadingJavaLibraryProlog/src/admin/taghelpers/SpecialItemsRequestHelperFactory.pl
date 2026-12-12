% Generated Code Do Not Modify

jclass('JcSpecialItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcSpecialItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcSpecialItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.SpecialItemsRequestHelper"),
        set(sf('JcSpecialItemsRequestHelperFactory', 'FACTORYNAME'), "SpecialItemsRequestHelperFactory")]).

    
jmethod('JcSpecialItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcSpecialItemsRequestHelperFactory', jinit_JcSpecialItemsRequestHelperFactory, [], false))]).

jmethod('JcSpecialItemsRequestHelperFactory', i, jinit_JcSpecialItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSpecialItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcSpecialItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcSpecialItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

