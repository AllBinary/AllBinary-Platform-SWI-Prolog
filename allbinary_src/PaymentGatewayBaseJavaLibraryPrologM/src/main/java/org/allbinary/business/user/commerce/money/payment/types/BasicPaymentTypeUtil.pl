% Generated Code Do Not Modify

jclass('JcBasicPaymentTypeUtil', 'JObject', [], [f_paymentTypeVector = null], ['instance' = null], 'org.allbinary.business.user.commerce.money.payment.types', class).

jmethod('JcBasicPaymentTypeUtil', s, jclinit, [],
    [nop,
        set(sf('JcBasicPaymentTypeUtil', 'instance'), new('JcBasicPaymentTypeUtil', [])),
        do(scall('JcBasicPaymentTypeUtil', jclinitBlock1, []))]).

    
jmethod('JcBasicPaymentTypeUtil', s, jclinitBlock1, [],
    [nop]).

    
jmethod('JcBasicPaymentTypeUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicPaymentTypeUtil', 'instance'))]).

    
jmethod('JcBasicPaymentTypeUtil', s, jnew, [],
    [ret(alloc('JcBasicPaymentTypeUtil', jinit_JcBasicPaymentTypeUtil, [], false))]).

jmethod('JcBasicPaymentTypeUtil', i, jinit_JcBasicPaymentTypeUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paymentTypeVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicPaymentTypeUtil', i, jm_add, [l_paymentType],
    [nop,
        do(send(fld(this, f_paymentTypeVector), jm_add, [l_paymentType]))]).

    
jmethod('JcBasicPaymentTypeUtil', i, jm_get, [l_paymentTypeString],
    [nop,
        local(l_size, send(fld(this, f_paymentTypeVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_paymentType, send(fld(this, f_paymentTypeVector), jm_get, [l_i])),
            if(eq(send(send(l_paymentType, jm_getName, []), jm_compareTo, [l_paymentTypeString]), 0), [
                ret(l_paymentType)], [])]),
        throw(new('JcException', [cat(str("Unknown PaymentType: "), str(l_paymentTypeString))]))]).

    
jmethod('JcBasicPaymentTypeUtil', i, jm_isContain, [l_paymentType],
    [nop,
        ret(send(fld(this, f_paymentTypeVector), jm_contains, [l_paymentType]))]).

    
jmethod('JcBasicPaymentTypeUtil', i, jm_difference, [l_a_PaymentTypeVector],
    [nop,
        local(l_diff, new('JcBasicArrayListD', [])),
        local(l_size, send(fld(this, f_paymentTypeVector), jm_size, [])),
        for([local(l_i, 0)], cmp(lt, l_i, l_size), [do(pre(l_i, i, 1))], [
            local(l_paymentType, send(fld(this, f_paymentTypeVector), jm_get, [l_i])),
            if(not(send(l_a_PaymentTypeVector, jm_contains, [l_paymentType])), [
                do(send(l_diff, jm_add, [l_paymentType]))], [])]),
        ret(l_diff)]).

