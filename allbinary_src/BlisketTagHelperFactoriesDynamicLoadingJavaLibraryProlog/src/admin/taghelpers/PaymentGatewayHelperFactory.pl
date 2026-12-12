% Generated Code Do Not Modify

jclass('JcPaymentGatewayHelperFactory', 'JObject', ['JcTagHelperFactoryInterface'], [], ['CLASSNAME' = null, 'FACTORYNAME' = null], 'admin.taghelpers', class).

jmethod('JcPaymentGatewayHelperFactory', s, jclinit, [],
    [nop,
        set(sf('JcPaymentGatewayHelperFactory', 'CLASSNAME'), "admin.taghelpers.PaymentGatewayHelper"),
        set(sf('JcPaymentGatewayHelperFactory', 'FACTORYNAME'), "PaymentGatewayFactory")]).

    
jmethod('JcPaymentGatewayHelperFactory', s, jnew, [],
    [ret(alloc('JcPaymentGatewayHelperFactory', jinit_JcPaymentGatewayHelperFactory, [], false))]).

jmethod('JcPaymentGatewayHelperFactory', i, jinit_JcPaymentGatewayHelperFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPaymentGatewayHelperFactory', i, jm_getInstance, [l_hashMap, l_pageContext],
    [nop,
        ret(scall('JcHelperFactory', jm_getInstance, [sf('JcPaymentGatewayHelperFactory', 'FACTORYNAME'), sf('JcPaymentGatewayHelperFactory', 'CLASSNAME'), l_hashMap, l_pageContext]))]).

