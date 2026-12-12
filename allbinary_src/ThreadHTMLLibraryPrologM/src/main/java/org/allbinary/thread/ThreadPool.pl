% Generated Code Do Not Modify

jclass('JcThreadPool', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_NULL_RUNNABLE = null, f_threadPoolStrings = null, f_threadObjectUtil = null, f_isAlive = false, f_taskQueue = null, f_numThreads = 0, f_runningTask = false, f_currentPriorityRunnable = null], ['NORMAL_PRIORITY' = 0], 'org.allbinary.thread', class).

jmethod('JcThreadPool', s, jclinit, [],
    [nop,
        set(sf('JcThreadPool', 'NORMAL_PRIORITY'), 5)]).

    
jmethod('JcThreadPool', s, jnew, [l_poolName, l_numThreads, l_priority],
    [ret(alloc('JcThreadPool', jinit_JcThreadPool, [l_poolName, l_numThreads, l_priority], false))]).

jmethod('JcThreadPool', i, jinit_JcThreadPool, [l_poolName, l_numThreads, l_priority],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_NULL_RUNNABLE), scall('JcNullRunnable', jm_getInstance, [])),
        set(fld(this, f_threadPoolStrings), scall('JcThreadPoolStrings', jm_getInstance, [])),
        set(fld(this, f_threadObjectUtil), scall('JcThreadObjectUtil', jm_getInstance, [])),
        set(fld(this, f_taskQueue), new('JcBasicArrayListD', [])),
        set(fld(this, f_currentPriorityRunnable), fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE))]).

    
jmethod('JcThreadPool', i, jm_runAPriorityTask, [],
    [nop,
        if(not(send(fld(this, f_currentPriorityRunnable), jm_isDone, [])), [
            do(send(fld(this, f_currentPriorityRunnable), jm_run, []))], [
            local(l_runnable, send(this, jm_getTask, [])),
            if(eq(l_runnable, fld(this, f_NULL_RUNNABLE)), [
                ret], []),
            set(fld(this, f_currentPriorityRunnable), l_runnable),
            if(not(eq(fld(this, f_currentPriorityRunnable), fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE))), [
                do(send(fld(this, f_currentPriorityRunnable), jm_reset, [])),
                do(send(fld(this, f_currentPriorityRunnable), jm_run, []))], [])])]).

    
jmethod('JcThreadPool', i, jm_runATask, [],
    [nop,
        local(l_runnable, send(this, jm_getTask, [])),
        if(ne(l_runnable, null), [
            do(send(l_runnable, jm_run, []))], [])]).

    
jmethod('JcThreadPool', i, jm_init, [],
    [nop,
        if(not(fld(this, f_isAlive)), [
            set(fld(this, f_isAlive), true),
            set(fld(this, f_taskQueue), new('JcBasicArrayListD', []))], [])]).

    
jmethod('JcThreadPool', i, jm_runTaskWithPriority, [l_task],
    [nop,
        if(not(fld(this, f_isAlive)), [
            do(send(this, jm_init, []))], []),
        if(ne(l_task, null), [
            local(l_size, send(fld(this, f_taskQueue), jm_size, [])),
            local(l_runnable, null),
            local(l_lowerPriorityRunnable, fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE)),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_runnable, send(fld(this, f_taskQueue), jm_get, [l_index])),
                if(cmp(gt, send(l_runnable, jm_getPriority, []), send(l_task, jm_getPriority, [])), [
                    set(l_lowerPriorityRunnable, l_runnable),
                    break], [])]),
            if(eq(l_lowerPriorityRunnable, fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE)), [
                do(send(fld(this, f_taskQueue), jm_add, [l_task]))], [
                local(l_index, send(fld(this, f_taskQueue), jm_indexOf, [l_lowerPriorityRunnable])),
                do(send(fld(this, f_taskQueue), jm_addAt, [l_index, l_task]))])], [])]).

    
jmethod('JcThreadPool', i, jm_runTask, [l_task],
    [nop,
        if(not(fld(this, f_isAlive)), [
            do(send(this, jm_init, []))], []),
        if(ne(l_task, null), [
            do(send(fld(this, f_taskQueue), jm_add, [l_task]))], [])]).

    
jmethod('JcThreadPool', i, jm_getTask, [],
    [nop,
        if(send(fld(this, f_taskQueue), jm_isEmpty, []), [
            ret(fld(this, f_NULL_RUNNABLE))], []),
        ret(send(fld(this, f_taskQueue), jm_removeAt, [0]))]).

    
jmethod('JcThreadPool', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_taskQueue), jm_clear, []))]).

    
jmethod('JcThreadPool', i, jm_close, [],
    [nop,
        if(fld(this, f_isAlive), [
            set(fld(this, f_isAlive), false),
            do(send(fld(this, f_taskQueue), jm_clear, [])),
            set(fld(this, f_currentPriorityRunnable), fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE))], [])]).

    
jmethod('JcThreadPool', i, jm_join, [],
    [nop,
        set(fld(this, f_isAlive), false),
        do(send(fld(this, f_taskQueue), jm_clear, [])),
        set(fld(this, f_currentPriorityRunnable), fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE))]).

    
jmethod('JcThreadPool', i, jm_isBusy, [],
    [nop,
        if(not(fld(this, f_isAlive)), [
            ret(false)], []),
        if(cmp(gt, send(fld(this, f_taskQueue), jm_size, []), 0), [
            ret(true)], []),
        if(fld(this, f_runningTask), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcThreadPool', i, jm_threadStarted, [],
    [nop]).

    
jmethod('JcThreadPool', i, jm_threadStopped, [],
    [nop,
        if(eq(fld(this, f_numThreads), 1), [
            set(fld(this, f_isAlive), false),
            do(send(fld(this, f_taskQueue), jm_clear, [])),
            set(fld(this, f_currentPriorityRunnable), fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE))], [])]).

    
jmethod('JcThreadPool', i, jm_startTask, [l_task],
    [nop]).

    
jmethod('JcThreadPool', i, jm_completedTask, [l_task],
    [nop]).

