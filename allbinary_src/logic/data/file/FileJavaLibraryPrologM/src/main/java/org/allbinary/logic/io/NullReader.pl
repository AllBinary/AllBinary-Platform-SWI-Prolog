% Generated Code Do Not Modify

jclass('JcNullReader', 'JcReader', [], [], ['NULL_READER' = null], 'org.allbinary.logic.io', class).

jmethod('JcNullReader', s, jclinit, [],
    [nop,
        do(scall('JcReader', jclinit, [])),
        set(sf('JcNullReader', 'NULL_READER'), new('JcNullReader', []))]).

jmethod('JcNullReader', s, jnew, [],
    [ret(alloc('JcNullReader', jinit_JcNullReader, [], false))]).

jmethod('JcNullReader', i, jinit_JcNullReader, [],
    [do(nv(this, 'JcReader', jinit_JcReader, []))]).

    
jmethod('JcNullReader', i, jm_read, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcNullReader', i, jm_read, [l_cbuf, l_off, l_len],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcNullReader', i, jm_ready, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullReader', i, jm_skip, [l_n],
    [nop,
        ret(0)]).

    
jmethod('JcNullReader', i, jm_close, [],
    [nop]).

