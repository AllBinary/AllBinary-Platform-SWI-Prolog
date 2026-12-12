% Generated Code Do Not Modify

jclass('JcPaymentTransactionData', 'JObject', [], [], ['NAME' = null], 'org.allbinary.business.user.commerce.money.payment.transaction', class).

jmethod('JcPaymentTransactionData', s, jclinit, [],
    [nop,
        set(sf('JcPaymentTransactionData', 'NAME'), "PAYMENTTRANSACTION_NAME")]).

    
jmethod('JcPaymentTransactionData', s, jnew, [],
    [ret(alloc('JcPaymentTransactionData', jinit_JcPaymentTransactionData, [], false))]).

jmethod('JcPaymentTransactionData', i, jinit_JcPaymentTransactionData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

