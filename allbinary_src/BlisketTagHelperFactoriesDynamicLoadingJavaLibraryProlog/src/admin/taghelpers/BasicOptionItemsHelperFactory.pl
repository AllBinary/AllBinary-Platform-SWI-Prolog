% Generated Code Do Not Modify

jclass('JcBasicOptionItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcBasicOptionItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicOptionItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.BasicOptionItemsHelper"),
        set(sf('JcBasicOptionItemsHelperFactory', 'FACTORYNAME'), "BasicOptionItemsHelperFactory")]).

    
jmethod('JcBasicOptionItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcBasicOptionItemsHelperFactory', jinit_JcBasicOptionItemsHelperFactory, [], false))]).

jmethod('JcBasicOptionItemsHelperFactory', i, jinit_JcBasicOptionItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicOptionItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcBasicOptionItemsHelperFactory', 'FACTORYNAME'), sf('JcBasicOptionItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

