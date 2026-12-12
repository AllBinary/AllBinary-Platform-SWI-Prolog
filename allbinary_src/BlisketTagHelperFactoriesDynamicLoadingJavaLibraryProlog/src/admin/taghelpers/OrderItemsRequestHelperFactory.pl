% Generated Code Do Not Modify

jclass('JcOrderItemsRequestHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcOrderItemsRequestHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrderItemsRequestHelperFactory', 'CLASSNAME'), "admin.taghelpers.OrderItemsRequestHelper"),
        set(sf('JcOrderItemsRequestHelperFactory', 'FACTORYNAME'), "OrderItemsRequestHelperFactory")]).

    
jmethod('JcOrderItemsRequestHelperFactory', s, jnew, [],
    [ret(alloc('JcOrderItemsRequestHelperFactory', jinit_JcOrderItemsRequestHelperFactory, [], false))]).

jmethod('JcOrderItemsRequestHelperFactory', i, jinit_JcOrderItemsRequestHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderItemsRequestHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcOrderItemsRequestHelperFactory', 'FACTORYNAME'), sf('JcOrderItemsRequestHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

