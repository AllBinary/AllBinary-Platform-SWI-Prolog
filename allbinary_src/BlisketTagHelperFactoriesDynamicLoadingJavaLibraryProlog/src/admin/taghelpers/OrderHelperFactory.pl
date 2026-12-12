% Generated Code Do Not Modify

jclass('JcOrderHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcOrderHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrderHelperFactory', 'CLASSNAME'), "admin.taghelpers.OrderHelper"),
        set(sf('JcOrderHelperFactory', 'FACTORYNAME'), "OrderHelperFactory")]).

    
jmethod('JcOrderHelperFactory', s, jnew, [],
    [ret(alloc('JcOrderHelperFactory', jinit_JcOrderHelperFactory, [], false))]).

jmethod('JcOrderHelperFactory', i, jinit_JcOrderHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcOrderHelperFactory', 'FACTORYNAME'), sf('JcOrderHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

