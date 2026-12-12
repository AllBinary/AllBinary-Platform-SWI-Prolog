% Generated Code Do Not Modify

jclass('JcAndroidBasicTitleProgressBar', 'JcProgressCanvas', ['JcDisplayChangeEventListener'], [f_showTitleProgressBarRunnable = null, f_dismissTitleProgressBarRunnable = null, f_titleProgressDialogPortionSetProgressRunnable = null, f_titleProgressDialogSetProgressRunnable = null, f_midletActivity = null, f_portion = 0, f_IMAGE = null, f_image = null, f_animation = null], ['RESOURCE' = null, 'background' = 0], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcAndroidBasicTitleProgressBar', s, jclinit, [],
    [nop,
        do(scall('JcProgressCanvas', jclinit, [])),
        set(sf('JcAndroidBasicTitleProgressBar', 'RESOURCE'), "ProgressImage")]).

    
jmethod('JcAndroidBasicTitleProgressBar', s, jnew, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcAndroidBasicTitleProgressBar', jinit_JcAndroidBasicTitleProgressBar, [l_title, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcAndroidBasicTitleProgressBar', i, jinit_JcAndroidBasicTitleProgressBar, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcProgressCanvas', jinit_JcProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor])),
        set(fld(this, f_showTitleProgressBarRunnable), scall('JcNullRunnable', jm_getInstance, [])),
        set(fld(this, f_dismissTitleProgressBarRunnable), scall('JcNullRunnable', jm_getInstance, [])),
        set(fld(this, f_titleProgressDialogPortionSetProgressRunnable), scall('JcNullRunnable', jm_getInstance, [])),
        set(fld(this, f_titleProgressDialogSetProgressRunnable), scall('JcNullRunnable', jm_getInstance, [])),
        set(fld(this, f_midletActivity), sf('JcAndroidUtil', 'NULL_ACTIVITY')),
        set(fld(this, f_portion), 0),
        set(fld(this, f_IMAGE), newarr([4], null)),
        set(fld(this, f_image), sf('JcNullImage', 'NULL_IMAGE')),
        set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        do(send(this, jm_init, [])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        local(l_size, alen(fld(this, f_IMAGE))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_IMAGE), l_index), sf('JcNullImage', 'NULL_IMAGE'))])]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_init, [],
    [nop,
        try([
            if(ne(sf('JcAndroidBasicTitleProgressBar', 'background'), 0), [
                do(send(scall('JcResourceUtil', jm_getInstance, []), jm_addResource, [sf('JcAndroidBasicTitleProgressBar', 'RESOURCE'), sf('JcAndroidBasicTitleProgressBar', 'background')])),
                do(scall('JcGameFeatureImageCacheFactory', jm_init, [])),
                set(fld(this, f_image), send(scall('JcImageCacheFactory', jm_getInstance, []), jm_getWithKey, [sf('JcAndroidBasicTitleProgressBar', 'RESOURCE')]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_initActivity, [l_activity],
    [nop,
        try([
            if(ne(fld(this, f_midletActivity), l_activity), [
                set(fld(this, f_midletActivity), l_activity),
                set(fld(this, f_showTitleProgressBarRunnable), new('JcShowTitleProgressBarRunnable', [fld(this, f_midletActivity), this])),
                set(fld(this, f_dismissTitleProgressBarRunnable), new('JcDismissTitleProgressBarRunnable', [fld(this, f_midletActivity), this])),
                set(fld(this, f_titleProgressDialogSetProgressRunnable), new('JcTitleProgressBarSetProgressRunnable', [fld(this, f_midletActivity), this])),
                set(fld(this, f_titleProgressDialogPortionSetProgressRunnable), new('JcTitleProgressBarPortionSetProgressRunnable', [fld(this, f_midletActivity), this])),
                do(send(this, jm_loadProgressImages, []))], []),
            do(send(this, jm_updateCurrent, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_INIT), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_updateCurrent, [],
    [nop,
        try([
            if(not(send(this, jm_isBackground, [])), [
                set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))], [
                if(ne(sf('JcAndroidBasicTitleProgressBar', 'background'), 0), [
                local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
                local(l_currentImage, null),
                if(send(l_displayInfo, jm_isPortrait, []), [
                    set(l_currentImage, send(this, jm_getImage, [0]))], [
                    set(l_currentImage, send(this, jm_getImage, [2]))]),
                if(eq(l_currentImage, null), [
                    set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))], [
                    set(fld(this, f_animation), new('JcImageAnimation', [l_currentImage, scall('JcAnimationBehavior', jm_getInstance, [])]))])], [])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_UPDATE), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        try([
            do(send(this, jm_loadProgressImages, [])),
            do(send(this, jm_updateCurrent, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(send(scall('JcExceptionUtil', jm_getInstance, []), jm_getStackTrace, [l_e]))), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT)])),
            set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_loadProgressImages, [],
    [nop,
        try([
            local(l_displayInfo, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
            local(l_lastWidth, send(l_displayInfo, jm_getLastWidth, [])),
            local(l_lastHeight, send(l_displayInfo, jm_getLastHeight, [])),
            if(send(l_displayInfo, jm_isPortraitWH, [l_lastWidth, l_lastHeight]), [
                do(send(this, jm_setImages, [0, l_lastWidth, l_lastHeight]))], [
                do(send(this, jm_setImages, [2, l_lastWidth, l_lastHeight]))])], [c(['JcIllegalArgumentException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("IllegalArgumentException "), str(send(scall('JcExceptionUtil', jm_getInstance, []), jm_getStackTrace, [l_e]))), this, "loadProgressImages"])),
            set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))]), c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(send(scall('JcExceptionUtil', jm_getInstance, []), jm_getStackTrace, [l_e]))), this, "loadProgressImages"])),
            set(fld(this, f_animation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_isInitialized, [],
    [nop,
        if(ne(fld(this, f_midletActivity), sf('JcAndroidUtil', 'NULL_ACTIVITY')), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_start, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME)])),
            do(sup(this, 'JcProgressCanvas', jm_start, [])),
            do(send(fld(this, f_midletActivity), jm_runOnUiThread, [fld(this, f_showTitleProgressBarRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_end, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME)])),
            do(send(fld(this, f_midletActivity), jm_runOnUiThread, [fld(this, f_dismissTitleProgressBarRunnable)])),
            do(sup(this, 'JcProgressCanvas', jm_end, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_addEarlyPortion, [l_value, l_text, l_index],
    [nop,
        try([
            set(fld(this, f_portion), l_value),
            do(sup(this, 'JcProgressCanvas', jm_addEarlyPortion, [l_value, l_text, l_index])),
            if(ne(fld(this, f_midletActivity), sf('JcAndroidUtil', 'NULL_ACTIVITY')), [
                do(send(fld(this, f_midletActivity), jm_runOnUiThread, [fld(this, f_titleProgressDialogPortionSetProgressRunnable)]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_ADD_PORTION), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_addPortion, [l_value, l_text, l_index],
    [nop,
        try([
            set(fld(this, f_portion), l_value),
            do(sup(this, 'JcProgressCanvas', jm_addPortion, [l_value, l_text, l_index])),
            do(send(fld(this, f_midletActivity), jm_runOnUiThread, [fld(this, f_titleProgressDialogPortionSetProgressRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_ADD_PORTION), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_addNormalPortion, [l_value, l_text],
    [nop,
        try([
            set(fld(this, f_portion), l_value),
            do(sup(this, 'JcProgressCanvas', jm_addNormalPortion, [l_value, l_text])),
            do(send(fld(this, f_midletActivity), jm_runOnUiThread, [fld(this, f_titleProgressDialogPortionSetProgressRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_ADD_PORTION), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_setValue, [l_value],
    [nop,
        try([
            do(sup(this, 'JcProgressCanvas', jm_setValue, [l_value])),
            do(send(fld(this, f_midletActivity), jm_runOnUiThread, [fld(this, f_titleProgressDialogSetProgressRunnable)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setValue", l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_waitUntilDisplayed, [],
    [nop]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_setImages, [l_index, l_lastWidth, l_lastHeight],
    [nop,
        local(l_image, fld(this, f_image)),
        if(ne(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
            if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_FULL_SCREEN)]), [
                if(eq(idx(fld(this, f_IMAGE), l_index), sf('JcNullImage', 'NULL_IMAGE')), [
                    set(idx(fld(this, f_IMAGE), l_index), send(scall('JcImageScaleUtil', jm_getInstance, []), jm_createImage2, [scall('JcImageCacheFactory', jm_getInstance, []), l_image, conv(d, l_lastWidth), conv(d, send(l_image, jm_getWidth, [])), bin(d, sub, conv(d, l_lastHeight), 20.0), conv(d, send(l_image, jm_getHeight, [])), false]))], [])], [
                local(l_nextIndex, bin(i, add, l_index, 1)),
                if(eq(idx(fld(this, f_IMAGE), l_nextIndex), sf('JcNullImage', 'NULL_IMAGE')), [
                    set(idx(fld(this, f_IMAGE), l_nextIndex), send(scall('JcImageScaleUtil', jm_getInstance, []), jm_createImage2, [scall('JcImageCacheFactory', jm_getInstance, []), l_image, conv(d, l_lastWidth), conv(d, send(l_image, jm_getWidth, [])), bin(d, sub, conv(d, l_lastHeight), 28.0), conv(d, send(l_image, jm_getHeight, [])), false]))], [])])], [])]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_initOpenGL, [l_graphics],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_INIT)])),
        set(fld(this, f_image), send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_getWithKey, [sf('JcAndroidBasicTitleProgressBar', 'RESOURCE')])),
        local(l_preResourceImageUtil, scall('JcPreResourceImageUtil', jm_getInstance, [])),
        local(l_size, alen(fld(this, f_IMAGE))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(ne(idx(fld(this, f_IMAGE), l_index), sf('JcNullImage', 'NULL_IMAGE')), [
                set(idx(fld(this, f_IMAGE), l_index), send(l_preResourceImageUtil, jm_encapsulate, [idx(fld(this, f_IMAGE), l_index)]))], [])]),
        do(send(this, jm_updateCurrent, []))]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_update, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcProgressCanvas', jm_update, [l_graphics]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
        do(send(this, jm_initOpenGL, [l_graphics])),
        set(fld(this, f_image), send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_getWithKey, [sf('JcAndroidBasicTitleProgressBar', 'RESOURCE')])),
        local(l_preResourceImageUtil, scall('JcPreResourceImageUtil', jm_getInstance, [])),
        local(l_size, alen(fld(this, f_IMAGE))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(ne(idx(fld(this, f_IMAGE), l_index), sf('JcNullImage', 'NULL_IMAGE')), [
                do(send(l_preResourceImageUtil, jm_update, [l_graphics, idx(fld(this, f_IMAGE), l_index)]))], [])])]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_getImage, [l_index],
    [nop,
        local(l_image, sf('JcNullImage', 'NULL_IMAGE')),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_FULL_SCREEN)]), [
            set(l_image, idx(fld(this, f_IMAGE), l_index))], [
            set(l_image, idx(fld(this, f_IMAGE), bin(i, add, l_index, 1)))]),
        ret(l_image)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_paint2, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcProgressCanvas', jm_paint2, [l_graphics]))], []),
        try([
            do(send(fld(this, f_animation), jm_paintXY, [l_graphics, 0, 20])),
            do(sup(this, 'JcProgressCanvas', jm_paint2, [l_graphics]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_PAINT), l_e]))])], none)]).

    
jmethod('JcAndroidBasicTitleProgressBar', s, jm_setBackgroundResource, [l_background],
    [nop,
        set(sf('JcAndroidBasicTitleProgressBar', 'background'), l_background)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_setBackground, [l_background],
    [nop,
        do(sup(this, 'JcProgressCanvas', jm_setBackground, [l_background])),
        do(send(this, jm_updateCurrent, []))]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_setPortion, [l_portion],
    [nop,
        set(fld(this, f_portion), l_portion)]).

    
jmethod('JcAndroidBasicTitleProgressBar', i, jm_getPortion, [],
    [nop,
        ret(fld(this, f_portion))]).

