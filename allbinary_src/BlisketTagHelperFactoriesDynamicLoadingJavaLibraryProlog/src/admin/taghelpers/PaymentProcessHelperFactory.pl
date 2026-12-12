% Generated Code Do Not Modify

jclass('JcPaymentProcessHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPaymentProcessHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentProcessHelperFactory', 'CLASSNAME'), "admin.taghelpers.PaymentProcessHelper"),
        set(sf('JcPaymentProcessHelperFactory', 'FACTORYNAME'), "PaymentProcessFactory")]).

    
jmethod('JcPaymentProcessHelperFactory', s, jnew, [],
    [ret(alloc('JcPaymentProcessHelperFactory', jinit_JcPaymentProcessHelperFactory, [], false))]).

jmethod('JcPaymentProcessHelperFactory', i, jinit_JcPaymentProcessHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentProcessHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPaymentProcessHelperFactory', 'FACTORYNAME'), sf('JcPaymentProcessHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

