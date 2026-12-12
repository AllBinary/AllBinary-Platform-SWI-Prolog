% Generated Code Do Not Modify

jclass('JcStoreFrontHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcStoreFrontHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontHelperFactory', 'CLASSNAME'), "admin.taghelpers.StoreFrontHelper"),
        set(sf('JcStoreFrontHelperFactory', 'FACTORYNAME'), "StoreFrontHelperFactory")]).

    
jmethod('JcStoreFrontHelperFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontHelperFactory', jinit_JcStoreFrontHelperFactory, [], false))]).

jmethod('JcStoreFrontHelperFactory', i, jinit_JcStoreFrontHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreFrontHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcStoreFrontHelperFactory', 'FACTORYNAME'), sf('JcStoreFrontHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

