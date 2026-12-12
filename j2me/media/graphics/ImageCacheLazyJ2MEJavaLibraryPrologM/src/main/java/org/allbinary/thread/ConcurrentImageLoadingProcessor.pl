% Generated Code Do Not Modify

jclass('JcConcurrentImageLoadingProcessor', 'JcBaseImageLoadingProcessor', [], [f_logUtil = null, f_runnable = null], [], 'org.allbinary.thread', class).

jclass('JcConcurrentImageLoadingProcessor_ImageCacheRunnable', 'JcABRunnable', [], [f_imageCache = null], [], 'org.allbinary.thread', class).

jmethod('JcConcurrentImageLoadingProcessor_ImageCacheRunnable', s, jclinit, [],
    [nop,
        do(scall('JcABRunnable', jclinit, []))]).

        
jmethod('JcConcurrentImageLoadingProcessor_ImageCacheRunnable', s, jnew, [l_imageCache],
    [ret(alloc('JcConcurrentImageLoadingProcessor_ImageCacheRunnable', jinit_JcConcurrentImageLoadingProcessor_ImageCacheRunnable, [l_imageCache], true))]).

jmethod('JcConcurrentImageLoadingProcessor_ImageCacheRunnable', i, jinit_JcConcurrentImageLoadingProcessor_ImageCacheRunnable, [l_imageCache],
    [nop,
        do(nv(this, 'JcABRunnable', jinit_JcABRunnable, [])),
            set(fld(this, f_imageCache), l_imageCache)]).

        
jmethod('JcConcurrentImageLoadingProcessor_ImageCacheRunnable', i, jm_run, [],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            try([
                do(send(this, jm_setRunning, [true])),
                do(send(fld(this, f_imageCache), jm_waitForLoadNow, [])),
                do(send(fld(this, f_imageCache), jm_loadImages, [])),
                do(send(fld(this, f_imageCache), jm_loadRemainingAnimations, [])),
                do(send(this, jm_setRunning, [false])),
                local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
                if(not(fld(l_progressCanvas, f_inProgress)), [
                    do(send(l_progressCanvas, jm_endFromInitialLazyLoadingComplete, []))], [])], [c(['JcException'], l_e, [
                do(send(this, jm_setRunning, [false])),
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(l_logUtil, jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_RUN), l_e]))])], none)]).

jmethod('JcConcurrentImageLoadingProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageLoadingProcessor', jclinit, []))]).

    
jmethod('JcConcurrentImageLoadingProcessor', s, jnew, [l_imageCache],
    [ret(alloc('JcConcurrentImageLoadingProcessor', jinit_JcConcurrentImageLoadingProcessor, [l_imageCache], false))]).

jmethod('JcConcurrentImageLoadingProcessor', i, jinit_JcConcurrentImageLoadingProcessor, [l_imageCache],
    [nop,
        do(nv(this, 'JcBaseImageLoadingProcessor', jinit_JcBaseImageLoadingProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_runnable), newouter(this, 'JcConcurrentImageLoadingProcessor_ImageCacheRunnable', [l_imageCache]))]).

    
jmethod('JcConcurrentImageLoadingProcessor', i, jm_runTask, [],
    [nop,
        if(not(send(fld(this, f_runnable), jm_isRunning, [])), [
            do(send(scall('JcImageThreadPool', jm_getInstance, []), jm_runTask, [fld(this, f_runnable)]))], [])]).

