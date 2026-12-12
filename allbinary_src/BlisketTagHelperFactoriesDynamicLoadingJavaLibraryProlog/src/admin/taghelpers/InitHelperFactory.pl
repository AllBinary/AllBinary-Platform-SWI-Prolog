% Generated Code Do Not Modify

jclass('JcInitHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcInitHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcInitHelperFactory', 'CLASSNAME'), "admin.taghelpers.InitHelper"),
        set(sf('JcInitHelperFactory', 'FACTORYNAME'), "InitHelperFactory")]).

    
jmethod('JcInitHelperFactory', s, jnew, [],
    [ret(alloc('JcInitHelperFactory', jinit_JcInitHelperFactory, [], false))]).

jmethod('JcInitHelperFactory', i, jinit_JcInitHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcInitHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcInitHelperFactory', 'FACTORYNAME'), sf('JcInitHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

