% Generated Code Do Not Modify

jclass('JcPooledThread', 'JcThread', [], [f_logUtil = null, f_commonStrings = null, f_threadObjectUtil = null, f_threadPool = null, f_INTERRUPT_EXCEPTION = null], [], 'org.allbinary.thread', class).

jmethod('JcPooledThread', s, jclinit, [],
    [nop,
        do(scall('JcThread', jclinit, []))]).

    
jmethod('JcPooledThread', s, jnew, [l_threadPool],
    [ret(alloc('JcPooledThread', jinit_JcPooledThread, [l_threadPool], false))]).

jmethod('JcPooledThread', i, jinit_JcPooledThread, [l_threadPool],
    [nop,
        do(nv(this, 'JcThread', jinit_JcThread, [send(l_threadPool, jm_createName, [])])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_threadObjectUtil), scall('JcThreadObjectUtil', jm_getInstance, [])),
        set(fld(this, f_INTERRUPT_EXCEPTION), "Exit InterruptedException"),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_threadPool), l_threadPool)]).

    
jmethod('JcPooledThread', i, jm_run, [],
    [nop,
        do(send(fld(this, f_threadPool), jm_threadStarted, [])),
        while(true, [
            local(l_task2, fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE)),
            try([
                set(l_task2, send(fld(this, f_threadPool), jm_getTask, [])),
                set(fld(fld(this, f_threadPool), f_runningTask), true),
                do(send(fld(this, f_threadPool), jm_startTask, [l_task2]))], [c(['JcInterruptedException'], l_ex, [
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                do(send(l_logUtil, jm_putF, [fld(this, f_INTERRUPT_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN)])),
                break])], none),
            if(eq(l_task2, fld(fld(this, f_threadObjectUtil), f_NULL_PRIORITY_RUNNABLE)), [
                break], []),
            try([
                do(send(l_task2, jm_run, [])),
                do(send(fld(this, f_threadPool), jm_completedTask, [l_task2])),
                set(fld(fld(this, f_threadPool), f_runningTask), false)], [c(['JcException'], l_e, [
                local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_task2])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]),
        do(send(fld(this, f_threadPool), jm_threadStopped, []))]).

