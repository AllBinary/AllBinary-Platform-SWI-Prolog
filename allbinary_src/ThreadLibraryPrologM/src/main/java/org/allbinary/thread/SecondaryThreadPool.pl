% Generated Code Do Not Modify

jclass('JcSecondaryThreadPool', 'JcThreadPool', [], [], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcSecondaryThreadPool', s, jclinit, [],
    [nop,
        do(scall('JcThreadPool', jclinit, [])),
        set(sf('JcSecondaryThreadPool', 'instance'), new('JcSecondaryThreadPool', ["Secondary", 1, sf('JcThreadPool', 'NORMAL_PRIORITY')]))]).

    
jmethod('JcSecondaryThreadPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSecondaryThreadPool', 'instance'))]).

    
jmethod('JcSecondaryThreadPool', s, jnew, [l_poolName, l_numThreads, l_priority],
    [ret(alloc('JcSecondaryThreadPool', jinit_JcSecondaryThreadPool, [l_poolName, l_numThreads, l_priority], false))]).

jmethod('JcSecondaryThreadPool', i, jinit_JcSecondaryThreadPool, [l_poolName, l_numThreads, l_priority],
    [nop,
        do(nv(this, 'JcThreadPool', jinit_JcThreadPool, [l_poolName, l_numThreads, l_priority]))]).

    
jmethod('JcSecondaryThreadPool', i, jm_runTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_threadPoolStrings), f_ADD_TASK)])),
        do(sup(this, 'JcThreadPool', jm_runTask, [l_task]))]).

    
jmethod('JcSecondaryThreadPool', i, jm_startTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_threadPoolStrings), f_START_TASK)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

    
jmethod('JcSecondaryThreadPool', i, jm_completedTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_threadPoolStrings), f_COMPLETE_TASK)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

