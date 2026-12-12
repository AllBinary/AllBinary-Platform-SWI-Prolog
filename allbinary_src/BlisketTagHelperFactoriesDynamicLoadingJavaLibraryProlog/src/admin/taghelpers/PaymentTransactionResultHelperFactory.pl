% Generated Code Do Not Modify

jclass('JcPaymentTransactionResultHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPaymentTransactionResultHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentTransactionResultHelperFactory', 'CLASSNAME'), "admin.taghelpers.PaymentTransactionResultHelper"),
        set(sf('JcPaymentTransactionResultHelperFactory', 'FACTORYNAME'), "PaymentTransactionResultFactory")]).

    
jmethod('JcPaymentTransactionResultHelperFactory', s, jnew, [],
    [ret(alloc('JcPaymentTransactionResultHelperFactory', jinit_JcPaymentTransactionResultHelperFactory, [], false))]).

jmethod('JcPaymentTransactionResultHelperFactory', i, jinit_JcPaymentTransactionResultHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentTransactionResultHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPaymentTransactionResultHelperFactory', 'FACTORYNAME'), sf('JcPaymentTransactionResultHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

