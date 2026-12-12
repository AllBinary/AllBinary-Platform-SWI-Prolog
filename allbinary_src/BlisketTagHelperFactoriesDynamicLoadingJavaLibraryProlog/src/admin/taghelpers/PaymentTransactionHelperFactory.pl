% Generated Code Do Not Modify

jclass('JcPaymentTransactionHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPaymentTransactionHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentTransactionHelperFactory', 'CLASSNAME'), "admin.taghelpers.PaymentTransactionHelper"),
        set(sf('JcPaymentTransactionHelperFactory', 'FACTORYNAME'), "PaymentTransactionFactory")]).

    
jmethod('JcPaymentTransactionHelperFactory', s, jnew, [],
    [ret(alloc('JcPaymentTransactionHelperFactory', jinit_JcPaymentTransactionHelperFactory, [], false))]).

jmethod('JcPaymentTransactionHelperFactory', i, jinit_JcPaymentTransactionHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentTransactionHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPaymentTransactionHelperFactory', 'FACTORYNAME'), sf('JcPaymentTransactionHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

