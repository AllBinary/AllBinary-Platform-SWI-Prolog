% Generated Code Do Not Modify

jclass('JcImageThreadPool', 'JcThreadPool', [], [f_logUtil_ImageThreadPool = null], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcImageThreadPool', s, jclinit, [],
    [nop,
        do(scall('JcThreadPool', jclinit, [])),
        set(sf('JcImageThreadPool', 'instance'), new('JcImageThreadPool', ["ImageLoader", 1, sf('JcThreadPool', 'NORMAL_PRIORITY')]))]).

    
jmethod('JcImageThreadPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageThreadPool', 'instance'))]).

    
jmethod('JcImageThreadPool', s, jnew, [l_poolName, l_numThreads, l_priority],
    [ret(alloc('JcImageThreadPool', jinit_JcImageThreadPool, [l_poolName, l_numThreads, l_priority], false))]).

jmethod('JcImageThreadPool', i, jinit_JcImageThreadPool, [l_poolName, l_numThreads, l_priority],
    [nop,
        do(nv(this, 'JcThreadPool', jinit_JcThreadPool, [l_poolName, l_numThreads, l_priority])),
        set(fld(this, f_logUtil_ImageThreadPool), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcImageThreadPool', i, jm_runTask, [l_task],
    [nop,
        do(sup(this, 'JcThreadPool', jm_runTask, [l_task]))]).

    
jmethod('JcImageThreadPool', i, jm_startTask, [l_task],
    [nop]).

    
jmethod('JcImageThreadPool', i, jm_completedTask, [l_task],
    [nop]).

