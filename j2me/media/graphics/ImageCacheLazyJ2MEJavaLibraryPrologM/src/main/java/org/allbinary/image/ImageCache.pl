% Generated Code Do Not Modify

jclass('JcImageCache', 'JcImageCacheBase', [], [f_tsUtil = null, f_concurrentImageLoadingProcessor = null, f_commonStrings = null, f_commonSeps = null, f_resourceUtil = null, f_gameGlobalsFactory = null, f_gdResources = null, f_loadNowList = null, f_loadSoonList = null, f_loadList = null, f_loadAfterList = null, f_lock = null, f_firstTime = false, f_totalLoaded = 0, f_progressEnded = false, f_hasAnyLazyAnimationFactories = false, f_processor = null, f_endProcessor = null, f_LOAD_IMAGE_FOR_ANIMATION = null], ['NULL_IMAGE_CACHE' = null], 'org.allbinary.image', class).

jclass('JcImageCache_NotHTMLProcessor', 'JcProcessor', [], [], [], 'org.allbinary.image', class).

jmethod('JcImageCache_NotHTMLProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

jmethod('JcImageCache_NotHTMLProcessor', s, jnew, [],
    [ret(alloc('JcImageCache_NotHTMLProcessor', jinit_JcImageCache_NotHTMLProcessor, [], true))]).

jmethod('JcImageCache_NotHTMLProcessor', i, jinit_JcImageCache_NotHTMLProcessor, [],
    [do(nv(this, 'JcProcessor', jinit_JcProcessor, []))]).

        
jmethod('JcImageCache_NotHTMLProcessor', i, jm_process, [],
    [nop,
            do(send(lex(f_concurrentImageLoadingProcessor), jm_runTask, []))]).

jclass('JcImageCache_NotHTMLEndProcessor', 'JcProcessor', [], [], [], 'org.allbinary.image', class).

jmethod('JcImageCache_NotHTMLEndProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

jmethod('JcImageCache_NotHTMLEndProcessor', s, jnew, [],
    [ret(alloc('JcImageCache_NotHTMLEndProcessor', jinit_JcImageCache_NotHTMLEndProcessor, [], true))]).

jmethod('JcImageCache_NotHTMLEndProcessor', i, jinit_JcImageCache_NotHTMLEndProcessor, [],
    [do(nv(this, 'JcProcessor', jinit_JcProcessor, []))]).

        
jmethod('JcImageCache_NotHTMLEndProcessor', i, jm_process, [],
    [nop,
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_endIfPaintedSinceStart, []))]).

jclass('JcImageCache_HTMLEndProcessor', 'JcProcessor', [], [], [], 'org.allbinary.image', class).

jmethod('JcImageCache_HTMLEndProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

jmethod('JcImageCache_HTMLEndProcessor', s, jnew, [],
    [ret(alloc('JcImageCache_HTMLEndProcessor', jinit_JcImageCache_HTMLEndProcessor, [], true))]).

jmethod('JcImageCache_HTMLEndProcessor', i, jinit_JcImageCache_HTMLEndProcessor, [],
    [do(nv(this, 'JcProcessor', jinit_JcProcessor, []))]).

        
jmethod('JcImageCache_HTMLEndProcessor', i, jm_process, [],
    [nop,
            local(l_size, fld(lex(f_gdResources), f_currentLayoutRequiredTotal)),
            if(eq(l_size, 0), [
                local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
                do(send(l_progressCanvas, jm_endIfPaintedSinceStart, []))], [
                if(cmp(gt, lex(f_totalLoaded), bin(i, div, l_size, 12)), [
                local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
                do(send(l_progressCanvas, jm_endIfPaintedSinceStart, [])),
                set(lex(f_endProcessor), newouter(this, 'JcImageCache_NotHTMLEndProcessor', []))], [])])]).

jclass('JcImageCache_FirstProcessor', 'JcProcessor', [], [], [], 'org.allbinary.image', class).

jmethod('JcImageCache_FirstProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

jmethod('JcImageCache_FirstProcessor', s, jnew, [],
    [ret(alloc('JcImageCache_FirstProcessor', jinit_JcImageCache_FirstProcessor, [], true))]).

jmethod('JcImageCache_FirstProcessor', i, jinit_JcImageCache_FirstProcessor, [],
    [do(nv(this, 'JcProcessor', jinit_JcProcessor, []))]).

        
jmethod('JcImageCache_FirstProcessor', i, jm_process, [],
    [nop,
            do(send(enc('JcImageCache'), jm_firstProcess, []))]).

jmethod('JcImageCache', s, jclinit, [],
    [nop,
        do(scall('JcImageCacheBase', jclinit, [])),
        set(sf('JcImageCache', 'NULL_IMAGE_CACHE'), new('JcImageCache', []))]).

    
jmethod('JcImageCache', s, jnew, [],
    [ret(alloc('JcImageCache', jinit_JcImageCache, [], false))]).

jmethod('JcImageCache', i, jinit_JcImageCache, [],
    [nop,
        do(nv(this, 'JcImageCacheBase', jinit_JcImageCacheBase, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_concurrentImageLoadingProcessor), new('JcConcurrentImageLoadingProcessor', [this])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_resourceUtil), scall('JcResourceUtil', jm_getInstance, [])),
        set(fld(this, f_gameGlobalsFactory), scall('JcGameGlobalsFactory', jm_getInstance, [])),
        set(fld(this, f_gdResources), scall('JcGDResources', jm_getInstance, [])),
        set(fld(this, f_loadNowList), new('JcBasicArrayListD', [])),
        set(fld(this, f_loadSoonList), new('JcBasicArrayListD', [])),
        set(fld(this, f_loadList), new('JcBasicArrayListD', [])),
        set(fld(this, f_loadAfterList), new('JcBasicArrayListD', [])),
        set(fld(this, f_lock), new('JcSynchObject', [])),
        set(fld(this, f_firstTime), true),
        set(fld(this, f_totalLoaded), 0),
        set(fld(this, f_progressEnded), false),
        set(fld(this, f_hasAnyLazyAnimationFactories), false),
        set(fld(this, f_processor), newouter(this, 'JcImageCache_FirstProcessor', [])),
        set(fld(this, f_endProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_LOAD_IMAGE_FOR_ANIMATION), "Load Image Animation")]).

    
jmethod('JcImageCache', i, jm_firstProcess, [],
    [nop,
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        local(l_isHTML, scall('JcJ2MEUtil', jm_isHTML, [])),
        if(l_isHTML, [
            set(fld(this, f_processor), scall('JcProcessor', jm_getInstance, [])),
            set(fld(this, f_endProcessor), newouter(this, 'JcImageCache_HTMLEndProcessor', []))], [
            set(fld(this, f_processor), newouter(this, 'JcImageCache_NotHTMLProcessor', [])),
            set(fld(this, f_endProcessor), newouter(this, 'JcImageCache_NotHTMLEndProcessor', [])),
            try([
                do(send(this, jm_runTask, []))], [c(['JcException'], l_e, [
                do(send(l_logUtil, jm_putF, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME)]))])], none)])]).

    
jmethod('JcImageCache', i, jm_addListener, [l_renderer],
    [nop]).

    
jmethod('JcImageCache', i, jm_waitForLoadNow, [],
    [nop,
        if(fld(this, f_firstTime), [
            local(l_abToGBUtil, scall('JcABToGBUtil', jm_getInstance, [])),
            local(l_abCanvas, fld(l_abToGBUtil, f_abCanvas)),
            while(and(and(send(fld(this, f_loadNowList), jm_isEmpty, []), or(not(send(l_abCanvas, jm_isInitialized, [])), and(send(l_abCanvas, jm_isInitialized, []), fld(this, f_hasAnyLazyAnimationFactories)))), not(fld(this, f_progressEnded))), [
                do(scall('JcThread', jm_sleep, [120]))]),
            set(fld(this, f_firstTime), false)], [])]).

    
jmethod('JcImageCache', i, jm_loadImageForAnimation, [],
    [nop,
        local(l_lazyImageRotationAnimation, null),
        block([do(fld(this, f_lock)), 
            if(send(fld(this, f_loadNowList), jm_isEmpty, []), [
                do(send(fld(this, f_endProcessor), jm_process, [])),
                if(send(fld(this, f_loadSoonList), jm_isEmpty, []), [
                    if(send(fld(this, f_loadAfterList), jm_isEmpty, []), [
                        if(fld(this, f_firstTime), [], [
                            if(fld(fld(this, f_gameGlobalsFactory), f_newCanvas), [], [
                            do(send(this, jm_loadNextImage, []))])]),
                        ret], [
                        set(l_lazyImageRotationAnimation, send(fld(this, f_loadAfterList), jm_get, [0])),
                        if(send(this, jm_loadImageForLazyAnimation, [l_lazyImageRotationAnimation]), [
                            do(send(fld(this, f_loadAfterList), jm_remove, [l_lazyImageRotationAnimation]))], [])])], [
                    set(l_lazyImageRotationAnimation, send(fld(this, f_loadSoonList), jm_get, [0])),
                    if(send(this, jm_loadImageForLazyAnimation, [l_lazyImageRotationAnimation]), [
                        do(send(fld(this, f_loadSoonList), jm_remove, [l_lazyImageRotationAnimation]))], [])]),
                ret], []),
            set(l_lazyImageRotationAnimation, send(fld(this, f_loadNowList), jm_get, [0]))]),
        if(send(this, jm_loadImageForLazyAnimation, [l_lazyImageRotationAnimation]), [
            block([do(fld(this, f_lock)), 
                do(send(fld(this, f_loadNowList), jm_remove, [l_lazyImageRotationAnimation]))]),
            if(ne(fld(l_lazyImageRotationAnimation, f_layoutIndex), 0), [
                local(l_list, send(this, jm_getAssociated, [l_lazyImageRotationAnimation])),
                block([do(fld(this, f_lock)), 
                    local(l_size, send(l_list, jm_size, [])),
                    if(cmp(gt, l_size, 0), [
                        do(send(fld(this, f_loadSoonList), jm_addAllList, [l_list]))], [])])], []),
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            local(l_isHTML, scall('JcJ2MEUtil', jm_isHTML, [])),
            if(and(send(fld(this, f_loadNowList), jm_isEmpty, []), or(not(l_isHTML), fld(this, f_firstTime))), [
                do(send(l_progressCanvas, jm_endFromInitialLazyLoadingComplete, []))], [
                if(eq(bin(i, rem, fld(this, f_totalLoaded), 10), 0), [
                    do(send(l_progressCanvas, jm_addNormalPortion, [1, fld(this, f_LOAD_IMAGE_FOR_ANIMATION)]))], [])])], [])]).

    
jmethod('JcImageCache', i, jm_loadImages, [],
    [nop,
        while(or(not(send(fld(this, f_loadList), jm_isEmpty, [])), not(send(fld(this, f_loadNowList), jm_isEmpty, []))), [
            do(send(this, jm_loadImageForAnimations, [])),
            do(send(this, jm_loadNextImage, []))])]).

    
jmethod('JcImageCache', i, jm_loadImageForAnimations, [],
    [nop,
        while(not(send(fld(this, f_loadNowList), jm_isEmpty, [])), [
            do(send(this, jm_loadImageForAnimation, []))])]).

    
jmethod('JcImageCache', i, jm_loadRemainingAnimations, [],
    [nop,
        while(or(not(send(fld(this, f_loadAfterList), jm_isEmpty, [])), not(send(fld(this, f_loadNowList), jm_isEmpty, []))), [
            while(not(send(fld(this, f_loadNowList), jm_isEmpty, [])), [
                do(send(this, jm_loadImageForAnimation, []))]),
            local(l_lazyImageRotationAnimation, null),
            block([do(fld(this, f_lock)), 
                if(not(send(fld(this, f_loadAfterList), jm_isEmpty, [])), [
                    set(l_lazyImageRotationAnimation, send(fld(this, f_loadAfterList), jm_removeAt, [0]))], [])]),
            if(ne(l_lazyImageRotationAnimation, null), [
                do(send(this, jm_loadImageForLazyAnimation, [l_lazyImageRotationAnimation]))], [])])]).

    
jmethod('JcImageCache', i, jm_loadImageForLazyAnimation, [l_lazyImageRotationAnimation],
    [nop,
        local(l_image, send(fld(l_lazyImageRotationAnimation, f_animationInterfaceFactoryInterface), jm_getImage, [])),
        if(send(this, jm_loadImage, [l_image]), [
            do(send(l_lazyImageRotationAnimation, jm_setRealAnimation, [])),
            ret(true)], []),
        ret(false)]).

    
jmethod('JcImageCache', i, jm_loadNextImage, [],
    [nop,
        local(l_image, null),
        block([do(fld(this, f_lock)), 
            if(eq(send(fld(this, f_loadList), jm_size, []), 0), [
                ret], []),
            set(l_image, send(fld(this, f_loadList), jm_removeAt, [0]))]),
        do(send(this, jm_loadImage, [l_image]))]).

    
jmethod('JcImageCache', i, jm_loadImage, [l_image],
    [nop,
        if(send(l_image, jm_isReady, []), [
            ret(true)], [
            if(ne(send(l_image, jm_getImage, []), null), [
                if(send(l_image, jm_setReady, []), [
                    if(send(l_image, jm_isReady, []), [
                        do(pre(fld(this, f_totalLoaded), i, 1)),
                        ret(true)], [])], [])], [
                local(l_key, send(l_image, jm_getName, [])),
                local(l_image2, send(this, jm_creatImage, [l_key])),
                if(send(l_image2, jm_isReady, []), [
                    do(send(this, jm_init, [l_image, l_image2])),
                    ret(true)], [
                    do(send(l_image, jm_setImage, [send(l_image2, jm_getImage, [])]))])])]),
        ret(false)]).

    
jmethod('JcImageCache', i, jm_init, [l_image, l_image2],
    [nop,
        do(send(l_image, jm_init, [send(l_image2, jm_getImage, [])]))]).

    
jmethod('JcImageCache', i, jm_creatImage, [l_key],
    [nop,
        local(l_inputStream, send(fld(this, f_resourceUtil), jm_getResourceAsStream, [l_key])),
        local(l_image, send(scall('JcImageFactory', jm_getInstance, []), jm_createImageFromInputStream, [l_inputStream])),
        do(send(l_image, jm_setName, [l_key])),
        ret(l_image)]).

    
jmethod('JcImageCache', i, jm_get, [l_caller, l_width, l_height],
    [nop,
        local(l_foundIndex, send(this, jm_getIndexWH, [l_width, l_height])),
        local(l_image, send(this, jm_getFromAvailable, [l_foundIndex, l_width, l_height])),
        if(eq(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
            set(fld(this, f_volume), bin(i, add, fld(this, f_volume), bin(i, mul, l_width, l_height))),
            if(cmp(gt, fld(this, f_volume), 32000), [
                do(send(fld(this, f_tsUtil), jm_gc, [])),
                set(fld(this, f_volume), 0)], []),
            set(l_image, send(this, jm_createImage, [l_caller, l_width, l_height])),
            if(cmp(gt, fld(this, f_nextIndex), bin(i, sub, alen(fld(this, f_widths)), 1)), [
                if(eq(l_foundIndex, neg(i, 1)), [
                    set(l_foundIndex, fld(this, f_nextIndex)),
                    set(idx(fld(this, f_widths), fld(this, f_nextIndex)), l_width),
                    set(idx(fld(this, f_heights), fld(this, f_nextIndex)), l_height),
                    do(pre(fld(this, f_nextIndex), i, 1))], []),
                do(send(idx(fld(this, f_listOfList), l_foundIndex), jm_add, [l_image]))], [])], []),
        ret(l_image)]).

    
jmethod('JcImageCache', i, jm_getWithKey, [l_key],
    [nop,
        local(l_image, send(this, jm_getImage, [l_key])),
        if(eq(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
            local(l_inputStream, null),
            try([
                set(l_image, send(this, jm_createImageFromInputStream, [l_key, l_inputStream]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, ["Exception: Trying Again After GC", this, fld(fld(this, f_commonStrings), f_GET), l_e])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["InputStream: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_inputStream])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_GET)])),
                do(send(fld(this, f_tsUtil), jm_gc, [])),
                do(send(fld(this, f_tsUtil), jm_gc, [])),
                do(send(fld(this, f_logUtil), jm_putF, [scall('JcMemory', jm_getInfo, []), this, fld(fld(this, f_commonStrings), f_GET)])),
                do(scall('JcThread', jm_sleep, [100])),
                set(l_image, send(this, jm_createImageFromInputStream, [l_key, l_inputStream]))])], none),
            do(send(fld(this, f_hashtable), jm_put, [l_key, l_image]))], []),
        ret(l_image)]).

    
jmethod('JcImageCache', i, jm_getIndex, [l_key],
    [nop,
        local(l_gdResources, scall('JcGDResources', jm_getInstance, [])),
        local(l_resourceStringArray, fld(l_gdResources, f_resourceStringArray)),
        local(l_size, alen(l_resourceStringArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(idx(l_resourceStringArray, l_index), l_key), [
                ret(l_index)], [])]),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["unable to find key: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_key])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)])),
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcImageCache', i, jm_createImageFromInputStream, [l_key, l_inputStream],
    [nop,
        if(any([and(ne(l_inputStream, null), not(inst(l_inputStream, 'JcInputStream')))]), [ret(sup(this, 'JcImageCacheBase', jm_createImageFromInputStream, [l_key, l_inputStream]))], []),
        local(l_gdLazyResources, scall('JcGDLazyResources', jm_getInstance, [])),
        local(l_resourceStringArray, fld(l_gdLazyResources, f_requiredResourcesBeforeLoadingArray)),
        local(l_size, alen(l_resourceStringArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(l_key, idx(l_resourceStringArray, l_index)), [
                ret(send(this, jm_creatImage, [l_key]))], [])]),
        do(send(this, jm_runTask, [])),
        local(l_index, send(this, jm_getIndex, [l_key])),
        local(l_width, idx(fld(l_gdLazyResources, f_imageResourceWidthArray), l_index)),
        local(l_height, idx(fld(l_gdLazyResources, f_imageResourceHeightArray), l_index)),
        local(l_image, send(this, jm_createImageLater, [l_key, l_width, l_height])),
        block([do(fld(this, f_lock)), 
            do(send(fld(this, f_loadList), jm_add, [l_image]))]),
        ret(l_image)]).

    
jmethod('JcImageCache', i, jm_createImageLater, [l_key, l_width, l_height],
    [nop,
        ret(scall('JcImage', jm_createImageLater, [l_key, l_width, l_height]))]).

    
jmethod('JcImageCache', i, jm_getAssociated, [l_lazyImageRotationAnimation],
    [nop,
        local(l_list, new('JcBasicArrayListD', [])),
        block([do(fld(this, f_lock)), 
            local(l_lazyImageRotationAnimation2, null),
            local(l_size, send(fld(this, f_loadAfterList), jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_lazyImageRotationAnimation2, send(fld(this, f_loadAfterList), jm_get, [l_index])),
                if(eq(fld(l_lazyImageRotationAnimation2, f_instanceId), fld(l_lazyImageRotationAnimation, f_instanceId)), [
                    do(send(l_list, jm_add, [l_lazyImageRotationAnimation2]))], [])]),
            local(l_size2, send(l_list, jm_size, [])),
            for([local(l_index, 0)], cmp(lt, l_index, l_size2), [do(pre(l_index, i, 1))], [
                do(send(fld(this, f_loadAfterList), jm_remove, [send(l_list, jm_get, [l_index])]))])]),
        ret(l_list)]).

    
jmethod('JcImageCache', i, jm_add, [l_lazyImageRotationAnimation],
    [nop,
        block([do(fld(this, f_lock)), 
            do(send(fld(this, f_loadAfterList), jm_add, [l_lazyImageRotationAnimation]))])]).

    
jmethod('JcImageCache', i, jm_insertFirst, [l_lazyImageRotationAnimation],
    [nop,
        if(send(fld(this, f_loadNowList), jm_contains, [l_lazyImageRotationAnimation]), [], [
            block([do(fld(this, f_lock)), 
                do(send(fld(this, f_loadNowList), jm_add, [l_lazyImageRotationAnimation])),
                do(send(fld(this, f_loadAfterList), jm_remove, [l_lazyImageRotationAnimation]))])]),
        do(send(this, jm_runTask, []))]).

    
jmethod('JcImageCache', i, jm_progressEnded, [],
    [nop,
        set(fld(this, f_progressEnded), true)]).

    
jmethod('JcImageCache', i, jm_runTask, [],
    [nop,
        do(send(fld(this, f_processor), jm_process, []))]).

    
jmethod('JcImageCache', i, jm_initProgress, [],
    [nop,
        if(fld(this, f_firstTime), [
            set(fld(this, f_firstTime), false)], [])]).

    
jmethod('JcImageCache', i, jm_isLazy, [],
    [nop,
        ret(true)]).

