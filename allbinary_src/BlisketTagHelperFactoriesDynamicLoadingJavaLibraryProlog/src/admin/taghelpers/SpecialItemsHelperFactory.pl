% Generated Code Do Not Modify

jclass('JcSpecialItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcSpecialItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcSpecialItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.SpecialItemsHelper"),
        set(sf('JcSpecialItemsHelperFactory', 'FACTORYNAME'), "SpecialItemsHelperFactory")]).

    
jmethod('JcSpecialItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcSpecialItemsHelperFactory', jinit_JcSpecialItemsHelperFactory, [], false))]).

jmethod('JcSpecialItemsHelperFactory', i, jinit_JcSpecialItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcSpecialItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcSpecialItemsHelperFactory', 'FACTORYNAME'), sf('JcSpecialItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

