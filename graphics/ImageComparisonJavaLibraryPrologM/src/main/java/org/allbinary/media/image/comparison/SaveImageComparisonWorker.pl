% Generated Code Do Not Modify

jclass('JcSaveImageComparisonWorker', 'JObject', ['JcImageComparisonResultsListener'], [f_logUtil = null, f_commonStrings = null, f_running = false, f_imageComparisonInfoVector = null], [], 'org.allbinary.media.image.comparison', class).

jmethod('JcSaveImageComparisonWorker', s, jclinit, [],
    [nop]).

    
jmethod('JcSaveImageComparisonWorker', s, jnew, [],
    [ret(alloc('JcSaveImageComparisonWorker', jinit_JcSaveImageComparisonWorker, [], false))]).

jmethod('JcSaveImageComparisonWorker', i, jinit_JcSaveImageComparisonWorker, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageComparisonInfoVector), new('JcBasicArrayListD', []))]).

    
jmethod('JcSaveImageComparisonWorker', i, jm_onImageComparisonResultsEvent, [l_imageComparisonResultsEvent],
    [nop,
        do(send(fld(this, f_imageComparisonInfoVector), jm_add, [l_imageComparisonResultsEvent])),
        do(send(this, jm_run, []))]).

    
jmethod('JcSaveImageComparisonWorker', i, jm_onEvent, [l_allBinaryEventObject],
    [nop,
        do(send(this, jm_onImageComparisonResultsEvent, [l_allBinaryEventObject]))]).

    
jmethod('JcSaveImageComparisonWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcSaveImageComparisonWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcSaveImageComparisonWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            do(send(l_timeHelper, jm_setStartTimeTNT, [])),
            local(l_imageComparisonResultsEvent, send(fld(this, f_imageComparisonInfoVector), jm_get, [0])),
            local(l_imageComparisonInfo, send(l_imageComparisonResultsEvent, jm_getImageComparisonResult, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_imageComparisonInfo, jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(new('JcComparisonImageInputOutput', []), jm_save, [l_imageComparisonInfo, send(l_imageComparisonInfo, jm_getFrameTwo, [])])),
            do(send(fld(this, f_imageComparisonInfoVector), jm_remove, [l_imageComparisonInfo])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

