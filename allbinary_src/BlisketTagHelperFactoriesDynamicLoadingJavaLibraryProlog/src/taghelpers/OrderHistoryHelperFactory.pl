% Generated Code Do Not Modify

jclass('JcOrderHistoryHelperFactory', 'JObject', [], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'taghelpers', class).

jmethod('JcOrderHistoryHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrderHistoryHelperFactory', 'CLASSNAME'), "taghelpers.OrderHistoryHelper"),
        set(sf('JcOrderHistoryHelperFactory', 'FACTORYNAME'), "taghelpers.OrderHistoryHelperFactory")]).

    
jmethod('JcOrderHistoryHelperFactory', s, jnew, [],
    [ret(alloc('JcOrderHistoryHelperFactory', jinit_JcOrderHistoryHelperFactory, [], false))]).

jmethod('JcOrderHistoryHelperFactory', i, jinit_JcOrderHistoryHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderHistoryHelperFactory', s, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcOrderHistoryHelperFactory', 'FACTORYNAME'), sf('JcOrderHistoryHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

