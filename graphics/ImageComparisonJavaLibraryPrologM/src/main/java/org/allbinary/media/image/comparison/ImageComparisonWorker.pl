% Generated Code Do Not Modify

jclass('JcImageComparisonWorker', 'JcBasicEventHandler', ['JcCapturedImageWorkerResultsListener'], [f_logUtil_ImageComparisonWorker = null, f_commonStrings_ImageComparisonWorker = null, f_bufferedImageVector = null, f_imageComparatorConstraintsInterface = null, f_imageComparator = null, f_running = false, f_index2 = 0], [], 'org.allbinary.media.image.comparison', class).

jmethod('JcImageComparisonWorker', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcImageComparisonWorker', s, jnew, [l_imageComparatorConstraintsInterface],
    [ret(alloc('JcImageComparisonWorker', jinit_JcImageComparisonWorker, [l_imageComparatorConstraintsInterface], false))]).

jmethod('JcImageComparisonWorker', i, jinit_JcImageComparisonWorker, [l_imageComparatorConstraintsInterface],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_logUtil_ImageComparisonWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_ImageComparisonWorker), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_bufferedImageVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_imageComparatorConstraintsInterface), l_imageComparatorConstraintsInterface),
        set(fld(this, f_imageComparator), new('JcImageComparator', [l_imageComparatorConstraintsInterface]))]).

    
jmethod('JcImageComparisonWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcImageComparisonWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcImageComparisonWorker', i, jm_onCaptureEvent, [l_capturedImageWorkerResultsEvent],
    [nop,
        do(send(fld(this, f_bufferedImageVector), jm_add, [l_capturedImageWorkerResultsEvent])),
        if(cmp(gt, send(fld(this, f_bufferedImageVector), jm_size, []), 1), [
            do(send(this, jm_run, []))], [])]).

    
jmethod('JcImageComparisonWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onCaptureEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcImageComparisonWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_ImageComparisonWorker), jm_putF, [fld(fld(this, f_commonStrings_ImageComparisonWorker), f_START), this, fld(fld(this, f_commonStrings_ImageComparisonWorker), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            if(send(fld(this, f_imageComparatorConstraintsInterface), jm_isFrameAllowed, [fld(this, f_index2)]), [
                local(l_capturedImageWorkerResultsEvent, newarr([2], null)),
                set(idx(l_capturedImageWorkerResultsEvent, 0), send(fld(this, f_bufferedImageVector), jm_get, [0])),
                set(idx(l_capturedImageWorkerResultsEvent, 1), send(fld(this, f_bufferedImageVector), jm_get, [1])),
                if(and(send(fld(this, f_imageComparatorConstraintsInterface), jm_isImageValid, [send(idx(l_capturedImageWorkerResultsEvent, 0), jm_getBufferedImage, [])]), send(fld(this, f_imageComparatorConstraintsInterface), jm_isImageValid, [send(idx(l_capturedImageWorkerResultsEvent, 1), jm_getBufferedImage, [])])), [
                    local(l_imageComparisonResult, send(fld(this, f_imageComparator), jm_compare, [send(idx(l_capturedImageWorkerResultsEvent, 0), jm_getBufferedImage, []), send(idx(l_capturedImageWorkerResultsEvent, 1), jm_getBufferedImage, []), send(idx(l_capturedImageWorkerResultsEvent, 0), jm_getFrame, []), send(idx(l_capturedImageWorkerResultsEvent, 1), jm_getFrame, []), 0])),
                    local(l_frame, send(idx(l_capturedImageWorkerResultsEvent, 1), jm_getFrame, [])),
                    local(l_imageComparisonResultFrameCacheable, new('JcImageComparisonResultFrameCacheable', [l_imageComparisonResult, l_frame])),
                    do(send(scall('JcImageComparisonResultCacheSingleton', jm_getInstance, []), jm_add, [l_imageComparisonResultFrameCacheable])),
                    do(send(this, jm_fireEvent, [new('JcImageComparisonResultsEvent', [this, l_imageComparisonResult])])),
                    do(send(fld(this, f_logUtil_ImageComparisonWorker), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Image Comparison Result: "]), jm_append, [send(l_imageComparisonResult, jm_toString, [])]), jm_append, [" for frame: "]), jm_appendlong, [l_frame]), jm_toString, []), this, fld(fld(this, f_commonStrings_ImageComparisonWorker), f_RUN)]))], [
                    do(send(fld(this, f_logUtil_ImageComparisonWorker), jm_putF, ["An Image Was Not Valid: Image Worker Event Processing terminated", this, fld(fld(this, f_commonStrings_ImageComparisonWorker), f_RUN)]))])], []),
            do(send(fld(this, f_bufferedImageVector), jm_remove, [0])),
            do(pre(fld(this, f_index2), i, 1)),
            local(l_message, send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Frame: "]), jm_appendint, [fld(this, f_index2)]), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)]), jm_appendlong, [send(l_timeHelper, jm_getElapsedTNT, [])]), jm_toString, [])),
            do(send(fld(this, f_logUtil_ImageComparisonWorker), jm_putF, [l_message, this, fld(fld(this, f_commonStrings_ImageComparisonWorker), f_RUN)])),
            do(send(this, jm_setRunning, [false])),
            do(send(fld(this, f_logUtil_ImageComparisonWorker), jm_putF, [fld(fld(this, f_commonStrings_ImageComparisonWorker), f_END), this, fld(fld(this, f_commonStrings_ImageComparisonWorker), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_ImageComparisonWorker), jm_put, [fld(fld(this, f_commonStrings_ImageComparisonWorker), f_EXCEPTION), this, fld(fld(this, f_commonStrings_ImageComparisonWorker), f_RUN), l_e]))])], none)]).

