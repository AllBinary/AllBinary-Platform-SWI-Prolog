% Generated Code Do Not Modify

jclass('JcInventoryHelperFactory', 'JObject', [], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers', class).

jmethod('JcInventoryHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcInventoryHelperFactory', 'CLASSNAME'), "taghelpers.InventoryHelper"),
        set(sf('JcInventoryHelperFactory', 'FACTORYNAME'), "taghelpers.InventoryHelperFactory")]).

    
jmethod('JcInventoryHelperFactory', s, jnew, [],
    [ret(alloc('JcInventoryHelperFactory', jinit_JcInventoryHelperFactory, [], false))]).

jmethod('JcInventoryHelperFactory', i, jinit_JcInventoryHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInventoryHelperFactory', s, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcInventoryHelperFactory', 'FACTORYNAME'), sf('JcInventoryHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

