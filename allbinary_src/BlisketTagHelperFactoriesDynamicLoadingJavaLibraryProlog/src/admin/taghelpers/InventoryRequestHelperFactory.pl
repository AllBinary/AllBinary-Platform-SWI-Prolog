% Generated Code Do Not Modify

jclass('JcInventoryRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcInventoryRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcInventoryRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.InventoryRequestHelper"),
        set(sf('JcInventoryRequestHelperFactory', 'FACTORYNAME'), "InventoryRequestHelperFactory")]).

    
jmethod('JcInventoryRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcInventoryRequestHelperFactory', jinit_JcInventoryRequestHelperFactory, [], false))]).

jmethod('JcInventoryRequestHelperFactory', i, jinit_JcInventoryRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInventoryRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcInventoryRequestHelperFactory', 'FACTORYNAME'), sf('JcInventoryRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

