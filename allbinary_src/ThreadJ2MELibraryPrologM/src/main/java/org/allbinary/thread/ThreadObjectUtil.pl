% Generated Code Do Not Modify

jclass('JcThreadObjectUtil', 'JObject', [], [f_NULL_PRIORITY_RUNNABLE = null], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcThreadObjectUtil', s, jclinit, [],
    [nop,
        set(sf('JcThreadObjectUtil', 'instance'), new('JcThreadObjectUtil', []))]).

jmethod('JcThreadObjectUtil', s, jnew, [],
    [ret(alloc('JcThreadObjectUtil', jinit_JcThreadObjectUtil, [], false))]).

jmethod('JcThreadObjectUtil', i, jinit_JcThreadObjectUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_PRIORITY_RUNNABLE), new('JcNullPriorityRunnable', []))]).

    
jmethod('JcThreadObjectUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcThreadObjectUtil', 'instance'))]).

    
jmethod('JcThreadObjectUtil', i, jm_notifyObject, [l_anyType],
    [nop,
        do(send(l_anyType, jm_notify, []))]).

    
jmethod('JcThreadObjectUtil', i, jm_waitObject, [l_anyType],
    [nop,
        do(send(l_anyType, jm_wait, []))]).

    
jmethod('JcThreadObjectUtil', i, jm_waitObjectFor, [l_anyType, l_delay],
    [nop,
        do(send(scall('JcTsUtil', jm_getInstance, []), jm_waitFor, [l_anyType, l_delay]))]).

    
jmethod('JcThreadObjectUtil', i, jm_processThread, [l_runnable],
    [nop,
        local(l_thread, new('JcThread', [l_runnable])),
        do(send(l_thread, jm_start, []))]).

