% Generated Code Do Not Modify

jclass('JcPaymentTransactionTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcPaymentTransactionTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcPaymentTransactionTag', s, jnew, [],
    [ret(alloc('JcPaymentTransactionTag', jinit_JcPaymentTransactionTag, [], false))]).

jmethod('JcPaymentTransactionTag', i, jinit_JcPaymentTransactionTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcPaymentTransactionHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcPaymentTransactionHelperFactory', [])]))]).

