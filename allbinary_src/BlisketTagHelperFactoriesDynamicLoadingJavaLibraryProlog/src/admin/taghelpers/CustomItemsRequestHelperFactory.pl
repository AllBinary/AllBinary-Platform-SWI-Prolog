% Generated Code Do Not Modify

jclass('JcCustomItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcCustomItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcCustomItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.CustomItemsRequestHelper"),
        set(sf('JcCustomItemsRequestHelperFactory', 'FACTORYNAME'), "CustomItemsRequestHelperFactory")]).

    
jmethod('JcCustomItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcCustomItemsRequestHelperFactory', jinit_JcCustomItemsRequestHelperFactory, [], false))]).

jmethod('JcCustomItemsRequestHelperFactory', i, jinit_JcCustomItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcCustomItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcCustomItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

