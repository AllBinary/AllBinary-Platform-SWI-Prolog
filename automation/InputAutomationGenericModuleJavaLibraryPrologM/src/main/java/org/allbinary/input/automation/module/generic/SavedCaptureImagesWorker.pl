% Generated Code Do Not Modify

jclass('JcSavedCaptureImagesWorker', 'JcBasicEventHandler', ['JcCaptureWorkerInterface'], [f_logUtil_SavedCaptureImagesWorker = null, f_commonStrings_SavedCaptureImagesWorker = null, f_running = false, f_screenScavangerRobot = null, f_savedCaptureGenericProfileDataWorkerType = null], ['index' = 0], 'org.allbinary.input.automation.module.generic', class).

jmethod('JcSavedCaptureImagesWorker', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcSavedCaptureImagesWorker', s, jnew, [l_savedCaptureGenericProfileDataWorkerType],
    [ret(alloc('JcSavedCaptureImagesWorker', jinit_JcSavedCaptureImagesWorker, [l_savedCaptureGenericProfileDataWorkerType], false))]).

jmethod('JcSavedCaptureImagesWorker', i, jinit_JcSavedCaptureImagesWorker, [l_savedCaptureGenericProfileDataWorkerType],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_logUtil_SavedCaptureImagesWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_SavedCaptureImagesWorker), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_savedCaptureGenericProfileDataWorkerType), l_savedCaptureGenericProfileDataWorkerType),
        set(fld(this, f_screenScavangerRobot), new('JcScreenScavangerRobot', [])),
        set(sf('JcSavedCaptureImagesWorker', 'index'), scall('JcProcessingFrameIndexFactory', jm_next, []))]).

    
jmethod('JcSavedCaptureImagesWorker', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcSavedCaptureImagesWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcSavedCaptureImagesWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcSavedCaptureImagesWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_SavedCaptureImagesWorker), jm_putF, [fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_START), this, fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            while(send(this, jm_isRunning, []), [
                do(send(l_timeHelper, jm_setStartTimeTNT, [])),
                local(l_frame, sf('JcSavedCaptureImagesWorker', 'index')),
                local(l_filePathStringBuffer, new('JcStringMaker', [])),
                do(send(l_filePathStringBuffer, jm_append, [send(fld(this, f_savedCaptureGenericProfileDataWorkerType), jm_getPath, [])])),
                do(send(l_filePathStringBuffer, jm_append, [scall('JcLongUtil', jm_fillIn, [send(l_frame, jm_toString, [])])])),
                do(send(l_filePathStringBuffer, jm_append, [send(fld(scall('JcMediaDataFactory', jm_getInstance, []), f_JPG), jm_getExtension, [])])),
                local(l_filePath, send(l_filePathStringBuffer, jm_toString, [])),
                do(send(fld(this, f_logUtil_SavedCaptureImagesWorker), jm_putF, [cat(str("Loading Image File Path: "), str(l_filePath)), this, fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_RUN)])),
                local(l_file, new('JcFile', [l_filePath])),
                if(send(l_file, jm_isFile, []), [
                    local(l_bufferedImage, scall('JcImageIO', jm_read, [l_file])),
                    do(pre(sf('JcSavedCaptureImagesWorker', 'index'), l, 1)),
                    do(send(scall('JcCapturedBufferedImagesCacheSingleton', jm_getInstance, []), jm_add, [new('JcBufferedImageFrameCacheable', [l_bufferedImage, l_frame])])),
                    local(l_capturedImageEvent, new('JcCapturedImageWorkerResultsEvent', [this, l_frame, l_bufferedImage])),
                    do(send(this, jm_fireEvent, [l_capturedImageEvent]))], [
                    do(send(fld(this, f_logUtil_SavedCaptureImagesWorker), jm_putF, [cat(str("Could Not Load File: "), str(l_filePath)), this, fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_RUN)]))]),
                do(send(fld(this, f_logUtil_SavedCaptureImagesWorker), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_RUN)])),
                do(send(this, jm_setRunning, [false]))]),
            do(send(fld(this, f_logUtil_SavedCaptureImagesWorker), jm_putF, [fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_END), this, fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_SavedCaptureImagesWorker), jm_put, [fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_EXCEPTION), this, fld(fld(this, f_commonStrings_SavedCaptureImagesWorker), f_RUN), l_e]))])], none)]).

