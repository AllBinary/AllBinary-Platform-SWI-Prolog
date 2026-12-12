% Generated Code Do Not Modify

jclass('JcBasicGroupItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasicGroupItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicGroupItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasicGroupItemsHelper"),
        set(sf('JcBasicGroupItemsHelperFactory', 'FACTORYNAME'), "BasicGroupItemsHelperFactory")]).

    
jmethod('JcBasicGroupItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcBasicGroupItemsHelperFactory', jinit_JcBasicGroupItemsHelperFactory, [], false))]).

jmethod('JcBasicGroupItemsHelperFactory', i, jinit_JcBasicGroupItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicGroupItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasicGroupItemsHelperFactory', 'FACTORYNAME'), sf('JcBasicGroupItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

