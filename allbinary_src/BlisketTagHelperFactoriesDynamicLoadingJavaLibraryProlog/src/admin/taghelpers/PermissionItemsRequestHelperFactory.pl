% Generated Code Do Not Modify

jclass('JcPermissionItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPermissionItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPermissionItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.PermissionItemsRequestHelper"),
        set(sf('JcPermissionItemsRequestHelperFactory', 'FACTORYNAME'), "PermissionItemsRequestHelperFactory")]).

    
jmethod('JcPermissionItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcPermissionItemsRequestHelperFactory', jinit_JcPermissionItemsRequestHelperFactory, [], false))]).

jmethod('JcPermissionItemsRequestHelperFactory', i, jinit_JcPermissionItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPermissionItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPermissionItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcPermissionItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

