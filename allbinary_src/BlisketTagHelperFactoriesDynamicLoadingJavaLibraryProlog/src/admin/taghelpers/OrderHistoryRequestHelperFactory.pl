% Generated Code Do Not Modify

jclass('JcOrderHistoryRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcOrderHistoryRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrderHistoryRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.OrderHistoryRequestHelper"),
        set(sf('JcOrderHistoryRequestHelperFactory', 'FACTORYNAME'), "OrderHistoryRequestHelperFactory")]).

    
jmethod('JcOrderHistoryRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcOrderHistoryRequestHelperFactory', jinit_JcOrderHistoryRequestHelperFactory, [], false))]).

jmethod('JcOrderHistoryRequestHelperFactory', i, jinit_JcOrderHistoryRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderHistoryRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcOrderHistoryRequestHelperFactory', 'FACTORYNAME'), sf('JcOrderHistoryRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

