% Generated Code Do Not Modify

jclass('JcCustomItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcCustomItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcCustomItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.CustomItemsHelper"),
        set(sf('JcCustomItemsHelperFactory', 'FACTORYNAME'), "CustomItemselperFactory")]).

    
jmethod('JcCustomItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcCustomItemsHelperFactory', jinit_JcCustomItemsHelperFactory, [], false))]).

jmethod('JcCustomItemsHelperFactory', i, jinit_JcCustomItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcCustomItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcCustomItemsHelperFactory', 'FACTORYNAME'), sf('JcCustomItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

