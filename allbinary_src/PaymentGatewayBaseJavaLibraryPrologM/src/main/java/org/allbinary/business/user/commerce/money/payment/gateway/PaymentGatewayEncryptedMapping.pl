% Generated Code Do Not Modify

jclass('JcPaymentGatewayEncryptedMapping', 'JObject', ['JcTableMappingInterface'], [f_paymentGatewayInterface = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewayEncryptedMapping', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGatewayEncryptedMapping', s, jnew, [l_paymentGatewayInterface],
    [ret(alloc('JcPaymentGatewayEncryptedMapping', jinit_JcPaymentGatewayEncryptedMapping, [l_paymentGatewayInterface], false))]).

jmethod('JcPaymentGatewayEncryptedMapping', i, jinit_JcPaymentGatewayEncryptedMapping, [l_paymentGatewayInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paymentGatewayInterface), l_paymentGatewayInterface)]).

    
jmethod('JcPaymentGatewayEncryptedMapping', i, jm_toHashMap, [],
    [nop,
        ret(send(fld(this, f_paymentGatewayInterface), jm_toHashMap, [true]))]).

    
jmethod('JcPaymentGatewayEncryptedMapping', i, jm_toVector, [],
    [nop,
        ret(send(fld(this, f_paymentGatewayInterface), jm_toVector, [true]))]).

    
jmethod('JcPaymentGatewayEncryptedMapping', i, jm_getKey, [],
    [nop,
        ret(send(fld(this, f_paymentGatewayInterface), jm_getKey, []))]).

