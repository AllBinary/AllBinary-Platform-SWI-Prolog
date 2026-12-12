% Generated Code Do Not Modify

jclass('JcStoreFrontsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcStoreFrontsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontsHelperFactory', 'CLASSNAME'), "admin.taghelpers.StoreFrontsHelper"),
        set(sf('JcStoreFrontsHelperFactory', 'FACTORYNAME'), "StoreFrontsHelperFactory")]).

    
jmethod('JcStoreFrontsHelperFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontsHelperFactory', jinit_JcStoreFrontsHelperFactory, [], false))]).

jmethod('JcStoreFrontsHelperFactory', i, jinit_JcStoreFrontsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreFrontsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcStoreFrontsHelperFactory', 'FACTORYNAME'), sf('JcStoreFrontsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

