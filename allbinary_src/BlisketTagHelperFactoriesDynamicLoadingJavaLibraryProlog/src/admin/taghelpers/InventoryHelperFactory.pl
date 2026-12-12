% Generated Code Do Not Modify

jclass('JcInventoryHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcInventoryHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcInventoryHelperFactory', 'CLASSNAME'), "admin.taghelpers.InventoryHelper"),
        set(sf('JcInventoryHelperFactory', 'FACTORYNAME'), "InventoryHelperFactory")]).

    
jmethod('JcInventoryHelperFactory', s, jnew, [],
    [ret(alloc('JcInventoryHelperFactory', jinit_JcInventoryHelperFactory, [], false))]).

jmethod('JcInventoryHelperFactory', i, jinit_JcInventoryHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInventoryHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcInventoryHelperFactory', 'FACTORYNAME'), sf('JcInventoryHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

