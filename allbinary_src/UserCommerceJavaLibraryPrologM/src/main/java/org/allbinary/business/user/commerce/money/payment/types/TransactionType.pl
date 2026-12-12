% Generated Code Do Not Modify

jclass('JcTransactionType', 'JObject', [], [f_name = null], [], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcTransactionType', s, jclinit, [],
    [nop]).

    
jmethod('JcTransactionType', s, jnew, [l_name],
    [ret(alloc('JcTransactionType', jinit_JcTransactionType, [l_name], false))]).

jmethod('JcTransactionType', i, jinit_JcTransactionType, [l_name],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_name)]).

    
jmethod('JcTransactionType', i, jm_isEqual, [l_transactionType],
    [nop,
        if(eq(send(send(this, jm_toString, []), jm_compareTo, [send(l_transactionType, jm_toString, [])]), 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcTransactionType', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

