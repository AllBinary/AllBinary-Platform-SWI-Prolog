% Generated Code Do Not Modify

jclass('JcNullOutputStream', 'JcOutputStream', [], [], ['NULL_OUTPUT_STREAM' = null], 'org.allbinary.logic.io', class).

jmethod('JcNullOutputStream', s, jclinit, [],
    [nop,
        do(scall('JcOutputStream', jclinit, [])),
        set(sf('JcNullOutputStream', 'NULL_OUTPUT_STREAM'), new('JcNullOutputStream', []))]).

jmethod('JcNullOutputStream', s, jnew, [],
    [ret(alloc('JcNullOutputStream', jinit_JcNullOutputStream, [], false))]).

jmethod('JcNullOutputStream', i, jinit_JcNullOutputStream, [],
    [do(nv(this, 'JcOutputStream', jinit_JcOutputStream, []))]).

    
jmethod('JcNullOutputStream', i, jm_write, [l_b],
    [nop]).

    
jmethod('JcNullOutputStream', i, jm_write, [l_b, l_off, l_len],
    [nop]).

    
jmethod('JcNullOutputStream', i, jm_close, [],
    [nop]).

