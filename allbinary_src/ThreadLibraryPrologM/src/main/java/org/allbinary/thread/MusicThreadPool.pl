% Generated Code Do Not Modify

jclass('JcMusicThreadPool', 'JcThreadPool', [], [], ['THREAD_POOL' = null], 'org.allbinary.thread', class).

jmethod('JcMusicThreadPool', s, jclinit, [],
    [nop,
        do(scall('JcThreadPool', jclinit, [])),
        set(sf('JcMusicThreadPool', 'THREAD_POOL'), new('JcThreadPool', ["Music", 2, sf('JcThreadPool', 'NORMAL_PRIORITY')]))]).

    
jmethod('JcMusicThreadPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMusicThreadPool', 'THREAD_POOL'))]).

    
jmethod('JcMusicThreadPool', s, jnew, [l_poolName, l_numThreads, l_priority],
    [ret(alloc('JcMusicThreadPool', jinit_JcMusicThreadPool, [l_poolName, l_numThreads, l_priority], false))]).

jmethod('JcMusicThreadPool', i, jinit_JcMusicThreadPool, [l_poolName, l_numThreads, l_priority],
    [nop,
        do(nv(this, 'JcThreadPool', jinit_JcThreadPool, [l_poolName, l_numThreads, l_priority]))]).

    
jmethod('JcMusicThreadPool', i, jm_runTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_threadPoolStrings), f_ADD_TASK)])),
        do(sup(this, 'JcThreadPool', jm_runTask, [l_task]))]).

    
jmethod('JcMusicThreadPool', i, jm_startTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_threadPoolStrings), f_START_TASK)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

    
jmethod('JcMusicThreadPool', i, jm_completedTask, [l_task],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_threadPoolStrings), f_COMPLETE_TASK)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task])]), jm_appendlong, [rt(currentTimeMillis, [])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

