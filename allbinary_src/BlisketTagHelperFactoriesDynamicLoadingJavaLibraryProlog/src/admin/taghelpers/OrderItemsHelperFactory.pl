% Generated Code Do Not Modify

jclass('JcOrderItemsHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcOrderItemsHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrderItemsHelperFactory', 'CLASSNAME'), "admin.taghelpers.OrderItemsHelper"),
        set(sf('JcOrderItemsHelperFactory', 'FACTORYNAME'), "OrderItemsHelperFactory")]).

    
jmethod('JcOrderItemsHelperFactory', s, jnew, [],
    [ret(alloc('JcOrderItemsHelperFactory', jinit_JcOrderItemsHelperFactory, [], false))]).

jmethod('JcOrderItemsHelperFactory', i, jinit_JcOrderItemsHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcOrderItemsHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcOrderItemsHelperFactory', 'FACTORYNAME'), sf('JcOrderItemsHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

