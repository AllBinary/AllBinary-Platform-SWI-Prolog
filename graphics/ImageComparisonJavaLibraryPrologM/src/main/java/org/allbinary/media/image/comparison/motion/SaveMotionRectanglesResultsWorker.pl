% Generated Code Do Not Modify

jclass('JcSaveMotionRectanglesResultsWorker', 'JObject', ['JcMotionRectanglesResultsListener'], [f_logUtil = null, f_commonStrings = null, f_running = false, f_motionRectanglesVector = null], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcSaveMotionRectanglesResultsWorker', s, jclinit, [],
    [nop]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', s, jnew, [],
    [ret(alloc('JcSaveMotionRectanglesResultsWorker', jinit_JcSaveMotionRectanglesResultsWorker, [], false))]).

jmethod('JcSaveMotionRectanglesResultsWorker', i, jinit_JcSaveMotionRectanglesResultsWorker, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_motionRectanglesVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', i, jm_getMotionRectanglesVector, [],
    [nop,
        ret(fld(this, f_motionRectanglesVector))]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', i, jm_onMotionRectanglesImageComparisonResultsEvent, [l_motionRectanglesResultsEvent],
    [nop,
        do(send(send(this, jm_getMotionRectanglesVector, []), jm_add, [l_motionRectanglesResultsEvent])),
        do(send(this, jm_run, []))]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onMotionRectanglesImageComparisonResultsEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcSaveMotionRectanglesResultsWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            local(l_motionRectanglesResultsEvent, send(send(this, jm_getMotionRectanglesVector, []), jm_get, [0])),
            local(l_motionRectangles, send(l_motionRectanglesResultsEvent, jm_getMotionRectangles, [])),
            do(send(new('JcMotionRectanglesImageInputOutput', []), jm_save, [l_motionRectangles, send(l_motionRectanglesResultsEvent, jm_getFrame, [])])),
            do(send(send(this, jm_getMotionRectanglesVector, []), jm_remove, [l_motionRectangles])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

