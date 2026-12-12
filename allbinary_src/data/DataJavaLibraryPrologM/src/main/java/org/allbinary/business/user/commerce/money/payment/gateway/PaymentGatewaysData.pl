% Generated Code Do Not Modify

jclass('JcPaymentGatewaysData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGatewaysData', s, jclinit, [],
    [nop,
        set(sf('JcPaymentGatewaysData', 'NAME'), "PAYMENTGATEWAYS_NAME")]).

    
jmethod('JcPaymentGatewaysData', s, jnew, [],
    [ret(alloc('JcPaymentGatewaysData', jinit_JcPaymentGatewaysData, [], false))]).

jmethod('JcPaymentGatewaysData', i, jinit_JcPaymentGatewaysData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

