% Generated Code Do Not Modify

jclass('JcInitException', 'JcException', [], [], [], 'org.allbinary.business.init', class).

jmethod('JcInitException', s, jclinit, [],
    [nop,
        do(scall('JcException', jclinit, []))]).

    
jmethod('JcInitException', s, jnew, [],
    [ret(alloc('JcInitException', jinit_JcInitException, [], false))]).

jmethod('JcInitException', i, jinit_JcInitException, [],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, []))]).

    
jmethod('JcInitException', s, jnew, [l_msg],
    [ret(alloc('JcInitException', jinit_JcInitException, [l_msg], false))]).

jmethod('JcInitException', i, jinit_JcInitException, [l_msg],
    [nop,
        do(nv(this, 'JcException', jinit_JcException, [l_msg]))]).

