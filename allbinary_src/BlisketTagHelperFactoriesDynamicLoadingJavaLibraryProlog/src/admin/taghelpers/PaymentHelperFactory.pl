% Generated Code Do Not Modify

jclass('JcPaymentHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPaymentHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentHelperFactory', 'CLASSNAME'), "admin.taghelpers.PaymentHelper"),
        set(sf('JcPaymentHelperFactory', 'FACTORYNAME'), "PaymentHelperFactory")]).

    
jmethod('JcPaymentHelperFactory', s, jnew, [],
    [ret(alloc('JcPaymentHelperFactory', jinit_JcPaymentHelperFactory, [], false))]).

jmethod('JcPaymentHelperFactory', i, jinit_JcPaymentHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPaymentHelperFactory', 'FACTORYNAME'), sf('JcPaymentHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

