% Generated Code Do Not Modify

jclass('JcMotionRectanglesWorker', 'JcBasicEventHandler', ['JcImageComparisonResultsListener'], [f_logUtil_MotionRectanglesWorker = null, f_commonStrings_MotionRectanglesWorker = null, f_imageComparisonInfoVector = null, f_motionRectangleConstraintsInterface = null, f_index = 0, f_running = false], [], 'org.allbinary.media.image.comparison.motion', class).

jmethod('JcMotionRectanglesWorker', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcMotionRectanglesWorker', s, jnew, [l_motionRectangleConstraintsInterface],
    [ret(alloc('JcMotionRectanglesWorker', jinit_JcMotionRectanglesWorker, [l_motionRectangleConstraintsInterface], false))]).

jmethod('JcMotionRectanglesWorker', i, jinit_JcMotionRectanglesWorker, [l_motionRectangleConstraintsInterface],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_logUtil_MotionRectanglesWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_MotionRectanglesWorker), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageComparisonInfoVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_motionRectangleConstraintsInterface), l_motionRectangleConstraintsInterface)]).

    
jmethod('JcMotionRectanglesWorker', i, jm_onImageComparisonResultsEvent, [l_imageComparisonResultsEvent],
    [nop,
        do(send(fld(this, f_imageComparisonInfoVector), jm_add, [l_imageComparisonResultsEvent])),
        do(send(this, jm_run, []))]).

    
jmethod('JcMotionRectanglesWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onImageComparisonResultsEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcMotionRectanglesWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcMotionRectanglesWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcMotionRectanglesWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_MotionRectanglesWorker), jm_putF, [fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_START), this, fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            local(l_imageComparisonResultsEvent, send(fld(this, f_imageComparisonInfoVector), jm_get, [0])),
            local(l_imageComparisonInfo, send(l_imageComparisonResultsEvent, jm_getImageComparisonResult, [])),
            do(send(fld(this, f_logUtil_MotionRectanglesWorker), jm_putF, [send(l_imageComparisonInfo, jm_toString, []), this, fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_RUN)])),
            local(l_allMotionRectangles, new('JcAllMotionRectangles', [l_imageComparisonInfo])),
            do(send(scall('JcAllMotionRectanglesResultsCacheSingleton', jm_getInstance, []), jm_add, [new('JcMotionRectanglesResultsFrameCacheable', [l_allMotionRectangles, send(l_imageComparisonInfo, jm_getFrameTwo, [])])])),
            local(l_consolidatedMotionRectangles, new('JcConsolidateMotionRectangles', [l_allMotionRectangles])),
            do(send(scall('JcConsolidatedMotionRectanglesResultsCacheSingleton', jm_getInstance, []), jm_add, [new('JcMotionRectanglesResultsFrameCacheable', [l_consolidatedMotionRectangles, send(l_imageComparisonInfo, jm_getFrameTwo, [])])])),
            local(l_constrainedMotionRectangles, new('JcConstrainedMotionRectangles', [fld(this, f_motionRectangleConstraintsInterface), l_consolidatedMotionRectangles])),
            do(send(l_constrainedMotionRectangles, jm_applyMotionRectangleConstraints, [l_consolidatedMotionRectangles])),
            do(send(scall('JcConstrainedMotionRectanglesResultsCacheSingleton', jm_getInstance, []), jm_add, [new('JcMotionRectanglesResultsFrameCacheable', [l_constrainedMotionRectangles, send(l_imageComparisonInfo, jm_getFrameTwo, [])])])),
            do(send(this, jm_fireEvent, [new('JcMotionRectanglesResultsEvent', [this, send(l_imageComparisonInfo, jm_getFrameTwo, []), l_constrainedMotionRectangles])])),
            do(send(fld(this, f_imageComparisonInfoVector), jm_remove, [l_imageComparisonResultsEvent])),
            do(pre(fld(this, f_index), l, 1)),
            do(send(fld(this, f_logUtil_MotionRectanglesWorker), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_RUN)])),
            do(send(this, jm_setRunning, [false])),
            do(send(fld(this, f_logUtil_MotionRectanglesWorker), jm_putF, [fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_END), this, fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_MotionRectanglesWorker), jm_put, [fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_EXCEPTION), this, fld(fld(this, f_commonStrings_MotionRectanglesWorker), f_RUN), l_e]))])], none)]).

