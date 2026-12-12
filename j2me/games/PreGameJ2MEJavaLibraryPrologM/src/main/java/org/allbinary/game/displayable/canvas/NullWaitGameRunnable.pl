% Generated Code Do Not Modify

jclass('JcNullWaitGameRunnable', 'JcGameRunnable', [], [], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcNullWaitGameRunnable', s, jclinit, [],
    [nop,
        do(scall('JcGameRunnable', jclinit, [])),
        set(sf('JcNullWaitGameRunnable', 'instance'), new('JcNullWaitGameRunnable', []))]).

jmethod('JcNullWaitGameRunnable', s, jnew, [],
    [ret(alloc('JcNullWaitGameRunnable', jinit_JcNullWaitGameRunnable, [], false))]).

jmethod('JcNullWaitGameRunnable', i, jinit_JcNullWaitGameRunnable, [],
    [do(nv(this, 'JcGameRunnable', jinit_JcGameRunnable, []))]).

    
jmethod('JcNullWaitGameRunnable', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullWaitGameRunnable', 'instance'))]).

