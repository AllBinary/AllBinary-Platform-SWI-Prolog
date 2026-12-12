% Generated Code Do Not Modify

jclass('JcPaymentException', 'JcException', [], [], [], 'org.allbinary.business.user.commerce.money.payment', class).

jmethod('JcPaymentException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

    
jmethod('JcPaymentException', s, jnew, [l_error],
    [ret(alloc('JcPaymentException', jinit_JcPaymentException, [l_error], false))]).

jmethod('JcPaymentException', i, jinit_JcPaymentException, [l_error],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, [l_error]))]).

