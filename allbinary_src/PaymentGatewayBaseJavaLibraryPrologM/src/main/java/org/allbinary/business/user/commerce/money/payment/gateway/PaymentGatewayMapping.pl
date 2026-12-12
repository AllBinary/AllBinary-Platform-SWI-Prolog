% Generated Code Do Not Modify

jclass('JcPaymentGatewayMapping', 'JObject', ['JcTableMappingInterface'], [f_paymentGatewayInterface = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayMapping', s, jnew, [l_paymentGatewayInterface],
    [ret(alloc('JcPaymentGatewayMapping', jinit_JcPaymentGatewayMapping, [l_paymentGatewayInterface], false))]).

jmethod('JcPaymentGatewayMapping', i, jinit_JcPaymentGatewayMapping, [l_paymentGatewayInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paymentGatewayInterface), l_paymentGatewayInterface)]).

    
jmethod('JcPaymentGatewayMapping', i, jm_toHashMap, [],
    [nop,
        ret(send(fld(this, f_paymentGatewayInterface), jm_toHashMap, [false]))]).

    
jmethod('JcPaymentGatewayMapping', i, jm_toVector, [],
    [nop,
        ret(send(fld(this, f_paymentGatewayInterface), jm_toVector, [false]))]).

    
jmethod('JcPaymentGatewayMapping', i, jm_getKey, [],
    [nop,
        ret(send(fld(this, f_paymentGatewayInterface), jm_getKey, []))]).

