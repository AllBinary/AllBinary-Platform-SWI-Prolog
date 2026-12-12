% Generated Code Do Not Modify

jclass('JcNullPriorityRunnable', 'JObject', ['JcPriorityRunnable'], [], [], 'org.allbinary.thread', class).

jmethod('JcNullPriorityRunnable', s, jclinit, [],
    [nop]).

jmethod('JcNullPriorityRunnable', s, jnew, [],
    [ret(alloc('JcNullPriorityRunnable', jinit_JcNullPriorityRunnable, [], false))]).

jmethod('JcNullPriorityRunnable', i, jinit_JcNullPriorityRunnable, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullPriorityRunnable', i, jm_getPriority, [],
    [nop,
        ret(0)]).

    
jmethod('JcNullPriorityRunnable', i, jm_isDone, [],
    [nop,
        ret(true)]).

    
jmethod('JcNullPriorityRunnable', i, jm_reset, [],
    [nop]).

    
jmethod('JcNullPriorityRunnable', i, jm_run, [],
    [nop]).

