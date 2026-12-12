% Generated Code Do Not Modify

jclass('JcNullRunnable', 'JcARunnable', [], [], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcNullRunnable', s, jclinit, [],
    [nop,
        do(scall('JcARunnable', jclinit, [])),
        set(sf('JcNullRunnable', 'instance'), new('JcNullRunnable', []))]).

    
jmethod('JcNullRunnable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullRunnable', 'instance'))]).

    
jmethod('JcNullRunnable', s, jnew, [],
    [ret(alloc('JcNullRunnable', jinit_JcNullRunnable, [], false))]).

jmethod('JcNullRunnable', i, jinit_JcNullRunnable, [],
    [nop,
        do(nv(this, 'JcARunnable', jinit_JcARunnable, []))]).

