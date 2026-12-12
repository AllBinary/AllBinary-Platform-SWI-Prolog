% Generated Code Do Not Modify

jclass('JcPermissionItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPermissionItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPermissionItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.PermissionItemsHelper"),
        set(sf('JcPermissionItemsHelperFactory', 'FACTORYNAME'), "PermissionItemsHelperFactory")]).

    
jmethod('JcPermissionItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcPermissionItemsHelperFactory', jinit_JcPermissionItemsHelperFactory, [], false))]).

jmethod('JcPermissionItemsHelperFactory', i, jinit_JcPermissionItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPermissionItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPermissionItemsHelperFactory', 'FACTORYNAME'), sf('JcPermissionItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

