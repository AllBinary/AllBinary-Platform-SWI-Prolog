% Generated Code Do Not Modify

jclass('JcUpdateOrderHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcUpdateOrderHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcUpdateOrderHelperFactory', 'CLASSNAME'), "admin.taghelpers.UpdateOrderHelper"),
        set(sf('JcUpdateOrderHelperFactory', 'FACTORYNAME'), "UpdateOrderHelperFactory")]).

    
jmethod('JcUpdateOrderHelperFactory', s, jnew, [],
    [ret(alloc('JcUpdateOrderHelperFactory', jinit_JcUpdateOrderHelperFactory, [], false))]).

jmethod('JcUpdateOrderHelperFactory', i, jinit_JcUpdateOrderHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcUpdateOrderHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcUpdateOrderHelperFactory', 'FACTORYNAME'), sf('JcUpdateOrderHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

