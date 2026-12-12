% Generated Code Do Not Modify

jclass('JcPaymentTransactionResultTag', 'JcTableTag', [], [], [], 'admin.tags', class).

jmethod('JcPaymentTransactionResultTag', s, jclinit, [],
    [nop,
        do(scall('JcTableTag', jclinit, []))]).

    
jmethod('JcPaymentTransactionResultTag', s, jnew, [],
    [ret(alloc('JcPaymentTransactionResultTag', jinit_JcPaymentTransactionResultTag, [], false))]).

jmethod('JcPaymentTransactionResultTag', i, jinit_JcPaymentTransactionResultTag, [],
    [nop,
        do(nv(this, 'JcTableTag', jinit_JcTableTag, [])),
        do(send(this, jm_setTagHelperFactory, [new('JcPaymentTransactionResultHelperFactory', [])])),
        do(send(this, jm_setTagRequestHelperFactory, [new('JcPaymentTransactionResultHelperFactory', [])]))]).

