% Generated Code Do Not Modify

jclass('JcImageComparisonSearchWorker', 'JcBasicEventHandler', ['JcImageComparisonResultsListener'], [f_logUtil_ImageComparisonSearchWorker = null, f_commonStrings_ImageComparisonSearchWorker = null, f_imageComparisonInfoVector = null, f_index = 0, f_running = false, f_imageSearchConstraintsInterface = null], [], 'org.allbinary.media.image.search', class).

jmethod('JcImageComparisonSearchWorker', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcImageComparisonSearchWorker', s, jnew, [l_imageSearchConstraintsInterface],
    [ret(alloc('JcImageComparisonSearchWorker', jinit_JcImageComparisonSearchWorker, [l_imageSearchConstraintsInterface], false))]).

jmethod('JcImageComparisonSearchWorker', i, jinit_JcImageComparisonSearchWorker, [l_imageSearchConstraintsInterface],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_logUtil_ImageComparisonSearchWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_ImageComparisonSearchWorker), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageComparisonInfoVector), new('JcBasicArrayListD', [])),
        set(fld(this, f_imageSearchConstraintsInterface), l_imageSearchConstraintsInterface)]).

    
jmethod('JcImageComparisonSearchWorker', i, jm_onImageComparisonResultsEvent, [l_imageComparisonResultsEvent],
    [nop,
        do(send(fld(this, f_imageComparisonInfoVector), jm_add, [send(l_imageComparisonResultsEvent, jm_getImageComparisonResult, [])])),
        do(send(this, jm_run, []))]).

    
jmethod('JcImageComparisonSearchWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onImageComparisonResultsEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcImageComparisonSearchWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcImageComparisonSearchWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcImageComparisonSearchWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_ImageComparisonSearchWorker), jm_putF, [fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_START), this, fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            local(l_imageComparisonInfo, send(fld(this, f_imageComparisonInfoVector), jm_get, [0])),
            do(send(fld(this, f_logUtil_ImageComparisonSearchWorker), jm_putF, [send(l_imageComparisonInfo, jm_toString, []), this, fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_RUN)])),
            local(l_latestBufferedImage, idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 1)),
            do(send(fld(this, f_imageComparisonInfoVector), jm_remove, [l_imageComparisonInfo])),
            do(pre(fld(this, f_index), l, 1)),
            do(send(fld(this, f_logUtil_ImageComparisonSearchWorker), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_RUN)])),
            do(send(this, jm_setRunning, [false])),
            do(send(fld(this, f_logUtil_ImageComparisonSearchWorker), jm_putF, [fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_END), this, fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_ImageComparisonSearchWorker), jm_put, [fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_EXCEPTION), this, fld(fld(this, f_commonStrings_ImageComparisonSearchWorker), f_RUN), l_e]))])], none)]).

