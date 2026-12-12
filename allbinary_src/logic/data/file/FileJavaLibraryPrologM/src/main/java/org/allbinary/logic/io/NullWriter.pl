% Generated Code Do Not Modify

jclass('JcNullWriter', 'JcWriter', [], [], ['NULL_WRITER' = null], 'org.allbinary.logic.io', class).

jmethod('JcNullWriter', s, jclinit, [],
    [nop,
        do(scall('JcWriter', jclinit, [])),
        set(sf('JcNullWriter', 'NULL_WRITER'), new('JcNullWriter', []))]).

jmethod('JcNullWriter', s, jnew, [],
    [ret(alloc('JcNullWriter', jinit_JcNullWriter, [], false))]).

jmethod('JcNullWriter', i, jinit_JcNullWriter, [],
    [do(nv(this, 'JcWriter', jinit_JcWriter, []))]).

    
jmethod('JcNullWriter', i, jm_write, [l_c],
    [ret(overload(this, [jm_write__1, jm_write__2], [['I'], ['T']], [l_c]))]).

jmethod('JcNullWriter', i, jm_write__1, [l_c],
    [nop]).

    
jmethod('JcNullWriter', i, jm_write, [l_cbuf, l_off, l_len],
    [ret(overload(this, [jm_write__1, jm_write__2], [['[', 'I', 'I'], ['T', 'I', 'I']], [l_cbuf, l_off, l_len]))]).

jmethod('JcNullWriter', i, jm_write__1, [l_cbuf, l_off, l_len],
    [nop]).

    
jmethod('JcNullWriter', i, jm_write__2, [l_str],
    [nop]).

    
jmethod('JcNullWriter', i, jm_write__2, [l_str, l_off, l_len],
    [nop]).

    
jmethod('JcNullWriter', i, jm_flush, [],
    [nop]).

    
jmethod('JcNullWriter', i, jm_close, [],
    [nop]).

