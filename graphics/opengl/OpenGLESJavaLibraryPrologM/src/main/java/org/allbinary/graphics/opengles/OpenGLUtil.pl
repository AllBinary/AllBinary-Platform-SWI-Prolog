% Generated Code Do Not Modify

jclass('JcOpenGLUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_renderStrings = null, f_canvasStrings = null, f_displayInfoSingleton = null, f_preResourceImageUtil = null, f_lockObject = null, f_anyType = null, f_list = null, f_runnableList = null, f_created = false, f_surfaceCreatedAndInitialized = false], ['instance' = null], 'org.allbinary.graphics.opengles', class).

jmethod('JcOpenGLUtil', s, jclinit, [],
    [nop,
        set(sf('JcOpenGLUtil', 'instance'), new('JcOpenGLUtil', []))]).

jmethod('JcOpenGLUtil', s, jnew, [],
    [ret(alloc('JcOpenGLUtil', jinit_JcOpenGLUtil, [], false))]).

jmethod('JcOpenGLUtil', i, jinit_JcOpenGLUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_renderStrings), scall('JcRendererStrings', jm_getInstance, [])),
        set(fld(this, f_canvasStrings), scall('JcCanvasStrings', jm_getInstance, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_preResourceImageUtil), scall('JcPreResourceImageUtil', jm_getInstance, [])),
        set(fld(this, f_lockObject), new('JcSynchObject', [])),
        set(fld(this, f_anyType), new('JcSynchObject', [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_runnableList), new('JcBasicArrayListD', [])),
        set(fld(this, f_created), false),
        set(fld(this, f_surfaceCreatedAndInitialized), false)]).

    
jmethod('JcOpenGLUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcOpenGLUtil', 'instance'))]).

    
jmethod('JcOpenGLUtil', i, jm_onSurfaceCreated, [l_gl],
    [nop,
        try([
            if(not(fld(this, f_created)), [
                set(fld(this, f_created), true),
                do(scall('JcPreLogUtil', jm_put, [cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)), str(send(scall('JcOpenGLCapabilities', jm_getInstance, []), jm_toString, []))), this, fld(fld(this, f_renderStrings), f_ON_SURFACE_CREATED)]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_renderStrings), f_ON_SURFACE_CREATED), l_e]))])], none)]).

    
jmethod('JcOpenGLUtil', i, jm_onSurfaceCreated, [l_gl, l_loadTextures],
    [nop,
        try([
            do(send(l_loadTextures, jm_load, [l_gl])),
            do(send(scall('JcOpenGLLogUtil', jm_getInstance, []), jm_logError, [l_gl]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_renderStrings), f_ON_SURFACE_CREATED), l_e]))])], none)]).

    
jmethod('JcOpenGLUtil', i, jm_onSurfaceChanged, [l_gl, l_graphics],
    [nop,
        if(not(fld(this, f_surfaceCreatedAndInitialized)), [
            do(send(l_graphics, jm_init, [])),
            set(fld(this, f_surfaceCreatedAndInitialized), true)], []),
        do(send(l_graphics, jm_update, [])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_update, [l_graphics])),
        do(send(scall('JcOpenGLImageCacheFactory', jm_getInstance, []), jm_update, [l_gl])),
        do(send(this, jm_processRunnables, [])),
        do(send(this, jm_set, [l_gl]))]).

    
jmethod('JcOpenGLUtil', i, jm_addImage, [l_image],
    [nop,
        local(l_encapsulateImage, send(fld(this, f_preResourceImageUtil), jm_encapsulate, [l_image])),
        if(ne(l_encapsulateImage, l_image), [
            block([do(fld(this, f_anyType)), 
                do(send(fld(this, f_list), jm_add, [l_encapsulateImage]))]),
            ret(l_encapsulateImage)], []),
        ret(l_image)]).

    
jmethod('JcOpenGLUtil', i, jm_clear, [],
    [nop,
        block([do(fld(this, f_anyType)), 
            do(send(fld(this, f_list), jm_clear, []))])]).

    
jmethod('JcOpenGLUtil', i, jm_addRunnable, [l_runnable],
    [nop,
        block([do(fld(this, f_lockObject)), 
            if(not(send(fld(this, f_runnableList), jm_contains, [l_runnable])), [
                do(send(fld(this, f_runnableList), jm_add, [l_runnable])),
                do(send(fld(this, f_displayInfoSingleton), jm_add, [fld(fld(this, f_canvasStrings), f_SCALED_IMAGES)]))], [])])]).

    
jmethod('JcOpenGLUtil', i, jm_processRunnables, [],
    [nop,
        block([do(fld(this, f_lockObject)), 
            local(l_runnable, null),
            local(l_size, send(fld(this, f_runnableList), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_runnable, send(fld(this, f_runnableList), jm_get, [l_index])),
                do(send(l_runnable, jm_run, []))]),
            do(send(fld(this, f_runnableList), jm_clear, []))])]).

    
jmethod('JcOpenGLUtil', i, jm_set, [l_gl],
    [nop,
        local(l_size, send(fld(this, f_list), jm_size, [])),
        local(l_image, null),
        for([local(l_index2, 0)], cmp(lt, l_index2, l_size), [do(pre(l_index2, i, 1))], [
            set(l_image, send(fld(this, f_list), jm_get, [l_index2])),
            do(send(l_image, jm_set, [l_gl]))])]).

