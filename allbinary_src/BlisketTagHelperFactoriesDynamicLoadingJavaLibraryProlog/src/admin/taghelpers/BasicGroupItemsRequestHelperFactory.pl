% Generated Code Do Not Modify

jclass('JcBasicGroupItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasicGroupItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicGroupItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasicGroupItemsRequestHelper"),
        set(sf('JcBasicGroupItemsRequestHelperFactory', 'FACTORYNAME'), "BasicGroupItemsRequestHelperFactory")]).

    
jmethod('JcBasicGroupItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcBasicGroupItemsRequestHelperFactory', jinit_JcBasicGroupItemsRequestHelperFactory, [], false))]).

jmethod('JcBasicGroupItemsRequestHelperFactory', i, jinit_JcBasicGroupItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicGroupItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasicGroupItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcBasicGroupItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

