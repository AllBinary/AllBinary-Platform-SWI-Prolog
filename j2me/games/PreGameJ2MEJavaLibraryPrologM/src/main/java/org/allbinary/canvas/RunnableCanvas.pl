% Generated Code Do Not Modify

jclass('JcRunnableCanvas', 'JcMyCanvas', ['JcRunnableInterface'], [f_nullUtil = null, f_stdUtil = null, f_systemWrapper = null, f_tsUtil = null, f_thread = null, f_currentThread = null, f_running = false, f_loopTimeHelper = null, f_runnableCanvasRefreshHelper = null, f_commonLabels = null, f_threadObjectUtil = null, f_SET_RUNNING = null, f_IS_RUNNING = null, f_THREAD = null, f_NOT_EQUAL = null, f_PAUSE_SLEEP = null, f_START_PAUSE = null, f_END_PAUSE = null, f_PROCESS_LOOP_SLEEP = null, f_pauseWait = 0, f_notified = false], [], 'org.allbinary.canvas', class).

jmethod('JcRunnableCanvas', s, jclinit, [],
    [nop,
        do(scall('JcMyCanvas', jclinit, []))]).

    
jmethod('JcRunnableCanvas', s, jnew, [l_commandListener, l_childNameList, l_hasParam],
    [ret(alloc('JcRunnableCanvas', jinit_JcRunnableCanvas, [l_commandListener, l_childNameList, l_hasParam], false))]).

jmethod('JcRunnableCanvas', i, jinit_JcRunnableCanvas, [l_commandListener, l_childNameList, l_hasParam],
    [nop,
        do(nv(this, 'JcMyCanvas', jinit_JcMyCanvas, [fld(scall('JcCommonStrings', jm_getInstance, []), f_UNKNOWN), l_childNameList])),
        set(fld(this, f_nullUtil), scall('JcNullUtil', jm_getInstance, [])),
        set(fld(this, f_stdUtil), scall('JcStdUtil', jm_getInstance, [])),
        set(fld(this, f_systemWrapper), scall('JcABSystemWrapper', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_thread), sf('JcNullThread', 'NULL_THREAD')),
        set(fld(this, f_currentThread), sf('JcNullThread', 'NULL_THREAD')),
        set(fld(this, f_loopTimeHelper), new('JcTimeDelayHelper', [fld(scall('JcNullWaitGameRunnable', jm_getInstance, []), f_WAIT)])),
        set(fld(this, f_runnableCanvasRefreshHelper), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_commonLabels), scall('JcCommonLabels', jm_getInstance, [])),
        set(fld(this, f_threadObjectUtil), scall('JcThreadObjectUtil', jm_getInstance, [])),
        set(fld(this, f_SET_RUNNING), "setRunning"),
        set(fld(this, f_IS_RUNNING), "isRunning"),
        set(fld(this, f_THREAD), "Thread: "),
        set(fld(this, f_NOT_EQUAL), " != "),
        set(fld(this, f_PAUSE_SLEEP), "pause sleep"),
        set(fld(this, f_START_PAUSE), "start pause - game thread sleep at: "),
        set(fld(this, f_END_PAUSE), "end pause - game thread sleep at: "),
        set(fld(this, f_PROCESS_LOOP_SLEEP), "processLoopSleep"),
        set(fld(this, f_pauseWait), 0),
        set(fld(this, f_notified), false),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["RunnableCanvas delay: "]), jm_appendint, [fld(fld(this, f_loopTimeHelper), f_delay)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_runnableCanvasRefreshHelper), new('JcRunnableCanvasRefreshHelper', [this])),
        if(ne(l_commandListener, null), [
            do(send(this, jm_initCommands, [l_commandListener]))], [
            if(l_hasParam, [
            do(send(fld(this, f_logUtil), jm_putF, ["commandListener was null", this, "initCommands"]))], [])])]).

    
jmethod('JcRunnableCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this, "initCommands"]))]).

    
jmethod('JcRunnableCanvas', i, jm_isMainCanvas, [],
    [nop,
        if(ne(send(this, jm_getCustomCommandListener, []), null), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcRunnableCanvas', i, jm_setThread, [l_thread],
    [nop,
        set(fld(this, f_thread), l_thread)]).

    
jmethod('JcRunnableCanvas', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running),
        if(not(fld(this, f_running)), [
            set(fld(this, f_thread), sf('JcNullThread', 'NULL_THREAD')),
            block([do(this), 
                do(send(fld(this, f_threadObjectUtil), jm_notifyObject, [this]))])], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_IS_RUNNING)]), jm_appendboolean, [fld(this, f_running)]), jm_toString, []), this, fld(this, f_SET_RUNNING)]))]).

    
jmethod('JcRunnableCanvas', i, jm_isRunning, [],
    [nop,
        if(eq(fld(this, f_thread), fld(this, f_currentThread)), [
            ret(fld(this, f_running))], [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_THREAD)])),
            if(ne(fld(this, f_thread), null), [
                do(send(l_stringBuffer, jm_append, [send(fld(this, f_thread), jm_toString, [])]))], []),
            do(send(l_stringBuffer, jm_append, [fld(this, f_NOT_EQUAL)])),
            if(ne(fld(this, f_currentThread), null), [
                do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [fld(this, f_currentThread)])]))], []),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_IS_RUNNING)])),
            ret(false)])]).

    
jmethod('JcRunnableCanvas', i, jm_getLoopTimeHelperP, [],
    [nop,
        ret(fld(this, f_loopTimeHelper))]).

    
jmethod('JcRunnableCanvas', i, jm_setWait, [l_wait],
    [nop,
        set(fld(fld(this, f_loopTimeHelper), f_delay), l_wait),
        set(fld(this, f_pauseWait), bin(l, mul, conv(l, l_wait), 3)),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["setWait - delay: "]), jm_appendint, [fld(fld(this, f_loopTimeHelper), f_delay)]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))]).

    
jmethod('JcRunnableCanvas', i, jm_getWait, [],
    [nop,
        ret(fld(fld(this, f_loopTimeHelper), f_delay))]).

    
jmethod('JcRunnableCanvas', i, jm_setCurrentThread, [],
    [nop,
        set(fld(this, f_currentThread), scall('JcThread', jm_currentThread, []))]).

    
jmethod('JcRunnableCanvas', i, jm_setCurrentThreadFake, [],
    [nop,
        set(fld(this, f_currentThread), fld(this, f_thread))]).

    
jmethod('JcRunnableCanvas', i, jm_showNotify, [],
    [nop,
        try([
            do(send(this, jm_stopWaiting, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "showNotify", l_e]))])], none)]).

    
jmethod('JcRunnableCanvas', i, jm_stopWaiting, [],
    [nop,
        set(fld(this, f_notified), true),
        block([do(this), 
            do(send(fld(this, f_threadObjectUtil), jm_notifyObject, [this]))]),
        do(send(this, jm_repaint, []))]).

    
jmethod('JcRunnableCanvas', i, jm_waitOnNotify, [l_wait],
    [nop,
        if(not(fld(this, f_notified)), [
            if(cmp(gt, l_wait, 0), [
                do(send(fld(this, f_threadObjectUtil), jm_waitObjectFor, [this, l_wait]))], [
                do(send(fld(this, f_threadObjectUtil), jm_waitObject, [this]))])], [])]).

    
jmethod('JcRunnableCanvas', i, jm_processSleep, [],
    [nop,
        do(scall('JcThread', jm_sleep, [fld(this, f_pauseWait)]))]).

    
jmethod('JcRunnableCanvas', i, jm_isPausable, [],
    [nop,
        ret(false)]).

    
jmethod('JcRunnableCanvas', i, jm_processGameSleep, [l_sleep],
    [nop,
        do(scall('JcThread', jm_sleep, [l_sleep]))]).

    
jmethod('JcRunnableCanvas', i, jm_processLoopSleep, [],
    [nop,
        do(send(fld(this, f_runnableCanvasRefreshHelper), jm_process, [])),
        if(send(this, jm_isPaused, []), [
            local(l_stringMaker, new('JcStringMaker', [])),
            if(and(send(this, jm_isRunning, []), not(send(this, jm_isSingleThread, []))), [
                do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                local(l_currentTimeMillis, send(fld(this, f_systemWrapper), jm_currentTimeMillis, [])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(l_stringMaker, jm_append, [fld(this, f_START_PAUSE)]), jm_appendlong, [l_currentTimeMillis]), jm_append, [fld(this, f_PAUSE_SLEEP)]), jm_appendlong, [fld(this, f_pauseWait)]), jm_toString, []), this, fld(this, f_PROCESS_LOOP_SLEEP)])),
                while(and(and(send(this, jm_isPaused, []), send(this, jm_isRunning, [])), not(send(this, jm_isSingleThread, []))), [
                    do(send(this, jm_processSleep, [])),
                    if(not(send(this, jm_isPausable, [])), [
                        do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
                        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, [fld(this, f_END_PAUSE)]), jm_appendlong, [l_currentTimeMillis]), jm_toString, []), this, fld(this, f_PROCESS_LOOP_SLEEP)])),
                        ret], [])])], [])], []),
        local(l_elapsedTime, send(fld(this, f_loopTimeHelper), jm_getElapsedTNT, [])),
        local(l_wait, conv(l, fld(fld(this, f_loopTimeHelper), f_delay))),
        if(cmp(gt, l_elapsedTime, l_wait), [
            set(l_elapsedTime, l_wait)], [
            do(send(this, jm_processGameSleep, [bin(l, sub, l_wait, l_elapsedTime)]))])]).

    
jmethod('JcRunnableCanvas', i, jm_isSingleThread, [],
    [nop,
        ret(false)]).

    
jmethod('JcRunnableCanvas', i, jm_run, [],
    [nop,
        do(send(this, jm_setCurrentThread, []))]).

    
jmethod('JcRunnableCanvas', i, jm_end2, [],
    [nop]).

    
jmethod('JcRunnableCanvas', i, jm_getType, [],
    [nop,
        ret(neg(i, 1))]).

