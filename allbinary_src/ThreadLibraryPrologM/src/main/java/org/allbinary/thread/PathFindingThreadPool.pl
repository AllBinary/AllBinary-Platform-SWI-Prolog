% Generated Code Do Not Modify

jclass('JcPathFindingThreadPool', 'JcThreadPool', [], [], ['instance' = null], 'org.allbinary.thread', class).

jmethod('JcPathFindingThreadPool', s, jclinit, [],
    [nop,
        do(scall('JcThreadPool', jclinit, [])),
        set(sf('JcPathFindingThreadPool', 'instance'), new('JcPathFindingThreadPool', ["PathFinding", 1, 1]))]).

    
jmethod('JcPathFindingThreadPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathFindingThreadPool', 'instance'))]).

    
jmethod('JcPathFindingThreadPool', s, jnew, [l_poolName, l_numThreads, l_priority],
    [ret(alloc('JcPathFindingThreadPool', jinit_JcPathFindingThreadPool, [l_poolName, l_numThreads, l_priority], false))]).

jmethod('JcPathFindingThreadPool', i, jinit_JcPathFindingThreadPool, [l_poolName, l_numThreads, l_priority],
    [nop,
        do(nv(this, 'JcThreadPool', jinit_JcThreadPool, [l_poolName, l_numThreads, sf('JcThreadPool', 'NORMAL_PRIORITY')]))]).

    
jmethod('JcPathFindingThreadPool', i, jm_runTaskWithPriority, [l_task],
    [nop,
        do(sup(this, 'JcThreadPool', jm_runTaskWithPriority, [l_task]))]).

    
jmethod('JcPathFindingThreadPool', i, jm_runTask, [l_task],
    [nop,
        do(sup(this, 'JcThreadPool', jm_runTask, [l_task]))]).

    
jmethod('JcPathFindingThreadPool', i, jm_startTask, [l_task],
    [nop]).

    
jmethod('JcPathFindingThreadPool', i, jm_completedTask, [l_task],
    [nop]).

