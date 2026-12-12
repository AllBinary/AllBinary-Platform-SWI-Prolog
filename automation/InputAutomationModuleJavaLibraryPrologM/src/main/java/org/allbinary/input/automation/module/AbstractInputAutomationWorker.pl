% Generated Code Do Not Modify

jclass('JcAbstractInputAutomationWorker', 'JObject', ['JcRunnableInterface'], [f_logUtil = null, f_commonStrings = null, f_index = 0, f_running = false, f_inputAutomationActionInterface = null, f_captureWorkerInterface = null, f_imageComparisonWorker = null, f_motionRectanglesWorker = null, f_captureThread = null], [], 'org.allbinary.input.automation.module', class).

jmethod('JcAbstractInputAutomationWorker', s, jclinit, [],
    [nop]).

    
jmethod('JcAbstractInputAutomationWorker', s, jnew, [l_inputAutomationActionInterface],
    [ret(alloc('JcAbstractInputAutomationWorker', jinit_JcAbstractInputAutomationWorker, [l_inputAutomationActionInterface], false))]).

jmethod('JcAbstractInputAutomationWorker', i, jinit_JcAbstractInputAutomationWorker, [l_inputAutomationActionInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_isAnyDataWorkerRunning, [],
    [nop,
        if(and(ne(fld(this, f_captureThread), null), or(or(or(send(fld(this, f_captureThread), jm_isAlive, []), send(send(this, jm_getCaptureWorker, []), jm_isRunning, [])), send(send(this, jm_getMotionRectanglesWorker, []), jm_isRunning, [])), send(send(this, jm_getImageComparisonWorker, []), jm_isRunning, []))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_startDataWorkers, [],
    [nop,
        if(not(send(this, jm_isAnyDataWorkerRunning, [])), [
            set(fld(this, f_captureThread), new('JcThread', [send(this, jm_getCaptureWorker, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Starting CaptureWorkers - Need more images - Thread State: "), str(send(send(fld(this, f_captureThread), jm_getState, []), jm_toString, []))), this, "startCaptureWorkers"])),
            do(send(fld(this, f_captureThread), jm_start, []))], [])]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_waitForDataWorkers, [],
    [nop,
        while(send(this, jm_isAnyDataWorkerRunning, []), [
            do(send(fld(this, f_logUtil), jm_putF, ["Waiting", this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(scall('JcThread', jm_sleep, [250]))])]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_stopDataWorkers, [],
    [nop,
        do(send(send(this, jm_getCaptureWorker, []), jm_setRunning, [false]))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_process, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            while(send(this, jm_isRunning, []), [
                do(send(l_timeHelper, jm_setStartTimeTNT, [])),
                do(send(this, jm_process, [])),
                do(pre(fld(this, f_index), l, 1)),
                do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, [])))), str(" Index: "))), str(fld(this, f_index))), this, fld(fld(this, f_commonStrings), f_RUN)]))]),
            do(send(this, jm_stopDataWorkers, [])),
            do(send(this, jm_waitForDataWorkers, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_getInputAutomationActionInterface, [],
    [nop,
        ret(fld(this, f_inputAutomationActionInterface))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_setInputAutomationActionInterface, [l_inputAutomationActionInterface],
    [nop,
        set(fld(this, f_inputAutomationActionInterface), l_inputAutomationActionInterface)]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_getCaptureWorker, [],
    [nop,
        ret(fld(this, f_captureWorkerInterface))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_setCaptureWorker, [l_captureWorkerInterface],
    [nop,
        set(fld(this, f_captureWorkerInterface), l_captureWorkerInterface)]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_getImageComparisonWorker, [],
    [nop,
        ret(fld(this, f_imageComparisonWorker))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_setImageComparisonWorker, [l_imageComparisonWorker],
    [nop,
        set(fld(this, f_imageComparisonWorker), l_imageComparisonWorker)]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_getMotionRectanglesWorker, [],
    [nop,
        ret(fld(this, f_motionRectanglesWorker))]).

    
jmethod('JcAbstractInputAutomationWorker', i, jm_setMotionRectanglesWorker, [l_motionRectanglesWorker],
    [nop,
        set(fld(this, f_motionRectanglesWorker), l_motionRectanglesWorker)]).

