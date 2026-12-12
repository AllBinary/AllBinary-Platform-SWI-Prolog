% Generated Code Do Not Modify

jclass('JcStoreFrontsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcStoreFrontsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcStoreFrontsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.StoreFrontsRequestHelper"),
        set(sf('JcStoreFrontsRequestHelperFactory', 'FACTORYNAME'), "StoreFrontsRequestHelperFactory")]).

    
jmethod('JcStoreFrontsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcStoreFrontsRequestHelperFactory', jinit_JcStoreFrontsRequestHelperFactory, [], false))]).

jmethod('JcStoreFrontsRequestHelperFactory', i, jinit_JcStoreFrontsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcStoreFrontsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcStoreFrontsRequestHelperFactory', 'FACTORYNAME'), sf('JcStoreFrontsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

