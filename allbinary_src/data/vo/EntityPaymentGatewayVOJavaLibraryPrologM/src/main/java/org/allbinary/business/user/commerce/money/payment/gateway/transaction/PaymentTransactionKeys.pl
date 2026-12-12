% Generated Code Do Not Modify

jclass('JcPaymentTransactionKeys', 'JObject', [], [f_key = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway.transaction', class).

jmethod('JcPaymentTransactionKeys', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentTransactionKeys', s, jnew, [l_value],
    [ret(alloc('JcPaymentTransactionKeys', jinit_JcPaymentTransactionKeys, [l_value], false))]).

jmethod('JcPaymentTransactionKeys', i, jinit_JcPaymentTransactionKeys, [l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_key), l_value)]).

    
jmethod('JcPaymentTransactionKeys', i, jm_toString, [],
    [nop,
        ret(fld(this, f_key))]).

