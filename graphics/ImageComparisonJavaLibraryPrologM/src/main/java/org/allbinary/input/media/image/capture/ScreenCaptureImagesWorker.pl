% Generated Code Do Not Modify

jclass('JcScreenCaptureImagesWorker', 'JcBasicEventHandler', ['JcCaptureWorkerInterface'], [f_logUtil_ScreenCaptureImagesWorker = null, f_commonStrings_ScreenCaptureImagesWorker = null, f_running = false, f_screenScavangerRobot = null], ['index' = 0], 'org.allbinary.input.media.image.capture', class).

jmethod('JcScreenCaptureImagesWorker', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcScreenCaptureImagesWorker', s, jnew, [],
    [ret(alloc('JcScreenCaptureImagesWorker', jinit_JcScreenCaptureImagesWorker, [], false))]).

jmethod('JcScreenCaptureImagesWorker', i, jinit_JcScreenCaptureImagesWorker, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_logUtil_ScreenCaptureImagesWorker), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings_ScreenCaptureImagesWorker), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_screenScavangerRobot), new('JcScreenScavangerRobot', [])),
        set(sf('JcScreenCaptureImagesWorker', 'index'), scall('JcProcessingFrameIndexFactory', jm_next, []))]).

    
jmethod('JcScreenCaptureImagesWorker', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_running))]).

    
jmethod('JcScreenCaptureImagesWorker', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_running), l_running)]).

    
jmethod('JcScreenCaptureImagesWorker', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcScreenCaptureImagesWorker', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil_ScreenCaptureImagesWorker), jm_putF, [fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_START), this, fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_RUN)])),
            do(send(this, jm_setRunning, [true])),
            local(l_timeHelper, new('JcTimeDelayHelper', [1000])),
            while(send(this, jm_isRunning, []), [
                do(send(l_timeHelper, jm_setStartTimeTNT, [])),
                local(l_bufferedImage, idx(send(fld(this, f_screenScavangerRobot), jm_getScreenAsBufferedImages, []), 0)),
                local(l_frame, sf('JcScreenCaptureImagesWorker', 'index')),
                do(pre(sf('JcScreenCaptureImagesWorker', 'index'), l, 1)),
                do(send(scall('JcCapturedBufferedImagesCacheSingleton', jm_getInstance, []), jm_add, [new('JcBufferedImageFrameCacheable', [l_bufferedImage, l_frame])])),
                local(l_capturedImageEvent, new('JcCapturedImageWorkerResultsEvent', [this, l_frame, l_bufferedImage])),
                do(send(this, jm_fireEvent, [l_capturedImageEvent])),
                do(send(fld(this, f_logUtil_ScreenCaptureImagesWorker), jm_putF, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_ELAPSED)), str(send(l_timeHelper, jm_getElapsedTNT, []))), this, fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_RUN)])),
                do(send(this, jm_setRunning, [false]))]),
            do(send(fld(this, f_logUtil_ScreenCaptureImagesWorker), jm_putF, [fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_END), this, fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_ScreenCaptureImagesWorker), jm_put, [fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_EXCEPTION), this, fld(fld(this, f_commonStrings_ScreenCaptureImagesWorker), f_RUN), l_e]))])], none)]).

