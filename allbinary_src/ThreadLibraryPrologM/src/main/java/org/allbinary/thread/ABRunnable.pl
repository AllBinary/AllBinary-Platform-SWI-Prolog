% Generated Code Do Not Modify

jclass('JcABRunnable', 'JObject', ['JcRunnableInterface'], [f_running = false], [], 'org.allbinary.thread', class).

jmethod('JcABRunnable', s, jclinit, [],
    [nop]).

jmethod('JcABRunnable', s, jnew, [],
    [ret(alloc('JcABRunnable', jinit_JcABRunnable, [], false))]).

jmethod('JcABRunnable', i, jinit_JcABRunnable, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_running), false)]).

    
jmethod('JcABRunnable', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcABRunnable', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcABRunnable', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcABRunnable', i, jm_run, [],
    [nop]).

    
jmethod('JcABRunnable', i, jm_getType, [],
    [nop,
        ret(neg(i, 1))]).

