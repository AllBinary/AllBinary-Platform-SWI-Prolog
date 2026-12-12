% Generated Code Do Not Modify

jclass('JcMoneyException', 'JcException', [], [], [], 'org.allbinary.business.user.commerce.money', class).

jmethod('JcMoneyException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

    
jmethod('JcMoneyException', s, jnew, [],
    [ret(alloc('JcMoneyException', jinit_JcMoneyException, [], false))]).

jmethod('JcMoneyException', i, jinit_JcMoneyException, [],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, []))]).

