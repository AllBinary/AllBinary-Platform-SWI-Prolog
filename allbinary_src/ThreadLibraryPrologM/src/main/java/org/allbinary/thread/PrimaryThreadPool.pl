% Generated Code Do Not Modify

jclass('JcPrimaryThreadPool', 'JcThreadPool', [], [], ['THREAD_POOL' = null], 'org.allbinary.thread', class).

jmethod('JcPrimaryThreadPool', s, jclinit, [],
    [nop,
        do(scall('JcThreadPool', jclinit, [])),
        set(sf('JcPrimaryThreadPool', 'THREAD_POOL'), new('JcThreadPool', ["Primary", 1, sf('JcThreadPool', 'NORMAL_PRIORITY')]))]).

    
jmethod('JcPrimaryThreadPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPrimaryThreadPool', 'THREAD_POOL'))]).

    
jmethod('JcPrimaryThreadPool', s, jnew, [l_poolName, l_numThreads, l_priority],
    [ret(alloc('JcPrimaryThreadPool', jinit_JcPrimaryThreadPool, [l_poolName, l_numThreads, l_priority], false))]).

jmethod('JcPrimaryThreadPool', i, jinit_JcPrimaryThreadPool, [l_poolName, l_numThreads, l_priority],
    [nop,
        do(nv(this, 'JcThreadPool', jinit_JcThreadPool, [l_poolName, l_numThreads, l_priority]))]).

    
jmethod('JcPrimaryThreadPool', i, jm_runTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_threadPoolStrings), f_ADD_TASK)])),
        do(sup(this, 'JcThreadPool', jm_runTask, [l_task]))]).

    
jmethod('JcPrimaryThreadPool', i, jm_startTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_threadPoolStrings), f_START_TASK)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

    
jmethod('JcPrimaryThreadPool', i, jm_completedTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_threadPoolStrings), f_COMPLETE_TASK)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

