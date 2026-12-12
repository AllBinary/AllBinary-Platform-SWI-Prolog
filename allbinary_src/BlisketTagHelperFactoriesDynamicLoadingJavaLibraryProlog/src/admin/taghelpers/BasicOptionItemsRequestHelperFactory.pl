% Generated Code Do Not Modify

jclass('JcBasicOptionItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasicOptionItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicOptionItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasicOptionItemsRequestHelper"),
        set(sf('JcBasicOptionItemsRequestHelperFactory', 'FACTORYNAME'), "BasicOptionItemsRequestHelperFactory")]).

    
jmethod('JcBasicOptionItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcBasicOptionItemsRequestHelperFactory', jinit_JcBasicOptionItemsRequestHelperFactory, [], false))]).

jmethod('JcBasicOptionItemsRequestHelperFactory', i, jinit_JcBasicOptionItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicOptionItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasicOptionItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcBasicOptionItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

