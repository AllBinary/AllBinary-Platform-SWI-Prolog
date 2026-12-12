% Generated Code Do Not Modify

jclass('JcNullABRunnable', 'JcABRunnable', [], [], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcNullABRunnable', s, jclinit, [],
    [nop,
        do(scall('JcABRunnable', jclinit, [])),
        set(sf('JcNullABRunnable', 'instance'), new('JcNullABRunnable', []))]).

jmethod('JcNullABRunnable', s, jnew, [],
    [ret(alloc('JcNullABRunnable', jinit_JcNullABRunnable, [], false))]).

jmethod('JcNullABRunnable', i, jinit_JcNullABRunnable, [],
    [do(nv(this, 'JcABRunnable', jinit_JcABRunnable, []))]).

    
jmethod('JcNullABRunnable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullABRunnable', 'instance'))]).

    
jmethod('JcNullABRunnable', i, jm_isRunning, [],
    [nop,
        ret(false)]).

