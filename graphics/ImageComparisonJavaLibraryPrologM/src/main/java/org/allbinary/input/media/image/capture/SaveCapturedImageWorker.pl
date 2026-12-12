% Generated Code Do Not Modify

jclass('JcSaveCapturedImageWorker', 'JcBasicEventHandler', ['JcCapturedImageWorkerResultsListener'], [f_logUtil_SaveCapturedImageWorker = null, f_commonStrings_SaveCapturedImageWorker = null, f_running = false, f_capturedImageWorkerResultsEventVector = null], [], 'org.allbinary.input.media.image.capture', class).

jmethod('JcSaveCapturedImageWorker', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcSaveCapturedImageWorker', s, jnew, [],
    [ret(alloc('JcSaveCapturedImageWorker', jinit_JcSaveCapturedImageWorker, [], false))]).

jmethod('JcSaveCapturedImageWorker', i, jinit_JcSaveCapturedImageWorker, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_logUtil_SaveCapturedImageWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_SaveCapturedImageWorker), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_capturedImageWorkerResultsEventVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcSaveCapturedImageWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcSaveCapturedImageWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcSaveCapturedImageWorker', i, jm_onCaptureEvent, [l_capturedImageEvent],
    [nop,
        do(send(fld(this, f_capturedImageWorkerResultsEventVector), jm_add, [l_capturedImageEvent])),
        do(send(this, jm_run, []))]).

    
jmethod('JcSaveCapturedImageWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onCaptureEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcSaveCapturedImageWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_SaveCapturedImageWorker), jm_putF, [fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_START), this, fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            local(l_capturedImageWorkerResultsEvent, send(fld(this, f_capturedImageWorkerResultsEventVector), jm_get, [0])),
            local(l_screenBufferedImage, send(l_capturedImageWorkerResultsEvent, jm_getBufferedImage, [])),
            do(send(new('JcCapturedImageInputOutput', []), jm_save, [l_screenBufferedImage, send(l_capturedImageWorkerResultsEvent, jm_getFrame, [])])),
            do(send(fld(this, f_capturedImageWorkerResultsEventVector), jm_remove, [l_capturedImageWorkerResultsEvent])),
            do(send(fld(this, f_logUtil_SaveCapturedImageWorker), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_RUN)])),
            do(send(this, jm_setRunning, [false])),
            do(send(fld(this, f_logUtil_SaveCapturedImageWorker), jm_putF, [fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_END), this, fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_SaveCapturedImageWorker), jm_put, [fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_EXCEPTION), this, fld(fld(this, f_commonStrings_SaveCapturedImageWorker), f_RUN), l_e]))])], none)]).

