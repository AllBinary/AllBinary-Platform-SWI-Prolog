% Generated Code Do Not Modify

jclass('JcImageCopyUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_gameFeatureFactory = null, f_features = null, f_openGLFeatureFactory = null, f_openGLUtil = null, f_openGLESImageExclusionUtil = null, f_NO_COPY = null, f_UNABLE = null, f_INFORMATION = null, f_LEADERBOARD = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageCopyUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageCopyUtil', 'instance'), new('JcImageCopyUtil', []))]).

    
jmethod('JcImageCopyUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCopyUtil', 'instance'))]).

    
jmethod('JcImageCopyUtil', s, jnew, [],
    [ret(alloc('JcImageCopyUtil', jinit_JcImageCopyUtil, [], false))]).

jmethod('JcImageCopyUtil', i, jinit_JcImageCopyUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameFeatureFactory), scall('JcGameFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, [])),
        set(fld(this, f_openGLFeatureFactory), scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_openGLUtil), scall('JcOpenGLUtil', jm_getInstance, [])),
        set(fld(this, f_openGLESImageExclusionUtil), scall('JcOpenGLESImageExclusionUtil', jm_getInstance, [])),
        set(fld(this, f_NO_COPY), "SWT should not copy images after initial loading as the alpha is not honored"),
        set(fld(this, f_UNABLE), "Unable to scale image without dimensions"),
        set(fld(this, f_INFORMATION), "about_"),
        set(fld(this, f_LEADERBOARD), "leaderboard")]).

    
jmethod('JcImageCopyUtil', i, jm_createImageForRotation, [l_originalImage],
    [nop,
        if(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), [
            local(l_image, l_originalImage),
            set(l_image, scall('JcSwtOpenGLESImageBridge', jm_addImage, [fld(this, f_openGLUtil), l_image])),
            ret(l_image)], [
            ret(send(this, jm_createImage, [l_originalImage]))])]).

    
jmethod('JcImageCopyUtil', i, jm_createImage, [l_originalImage],
    [nop,
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_originalImage)], []),
        local(l_originalImage2, l_originalImage),
        if(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), [
            if(cmp(ge, send(l_originalImage, jm_getType, []), sf('JcOpenGLESImage', 'TYPE')), [
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [l_originalImage])),
                set(l_originalImage2, scall('JcSwtOpenGLESImageBridge', jm_getBitmapImage, [l_openGLESImage]))], [])], []),
        local(l_image, null),
        if(send(l_originalImage2, jm_isMutable, []), [
            local(l_originalMutableImage, l_originalImage2),
            set(l_image, new('JcSwtMutableImage', [scall('JcSwtDeviceComponent', jm_createImage, [send(fld(l_originalMutableImage, f_image), jm_getImageData, [])])]))], [
            local(l_originalImmutableImage, l_originalImage2),
            set(l_image, new('JcSwtMutableImage', [scall('JcSwtDeviceComponent', jm_createImage, [send(fld(l_originalImmutableImage, f_image), jm_getImageData, [])])]))]),
        set(l_image, scall('JcSwtOpenGLESImageBridge', jm_addImage, [fld(this, f_openGLUtil), l_image])),
        ret(l_image)]).

    
jmethod('JcImageCopyUtil', i, jm_createImageWH, [l_originalImage, l_width, l_height, l_mutable],
    [nop,
        local(l_originalImage2, l_originalImage),
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_originalImage)], []),
        if(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), [
            if(scall('JcSwtOpenGLESImageBridge', jm_isCustomScaling, [fld(this, f_openGLESImageExclusionUtil), l_originalImage]), [
                ret(send(this, jm_createImage2, [l_originalImage, l_width, l_height, l_mutable]))], []),
            if(cmp(ge, send(l_originalImage, jm_getType, []), sf('JcOpenGLESImage', 'TYPE')), [
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [l_originalImage])),
                set(l_originalImage2, scall('JcSwtOpenGLESImageBridge', jm_getBitmapImage, [l_openGLESImage]))], [])], []),
        local(l_image, null),
        if(and(send(l_originalImage2, jm_isMutable, []), l_mutable), [
            local(l_originalMutableImage, l_originalImage2),
            if(ne(send(l_originalMutableImage, jm_getImage, []), null), [
                local(l_imageData2, send(fld(l_originalMutableImage, f_image), jm_getImageData, [])),
                local(l_imageData, send(l_imageData2, jm_scaledTo, [l_width, l_height])),
                set(l_image, new('JcSwtMutableImage', [scall('JcSwtDeviceComponent', jm_createImage, [l_imageData])]))], [
                set(l_image, new('JcSwtMutableImage', [send(l_originalMutableImage, jm_getName, []), new('JcPostLoadSwtMutableImageProcessor', [l_originalMutableImage])]))])], [
            local(l_originalImmutableImage, l_originalImage2),
            if(ne(send(l_originalImmutableImage, jm_getImage, []), null), [
                local(l_imageData2, send(fld(l_originalImmutableImage, f_image), jm_getImageData, [])),
                if(and(cmp(gt, l_width, 0), cmp(gt, l_height, 0)), [
                    local(l_imageData, send(l_imageData2, jm_scaledTo, [l_width, l_height])),
                    set(l_image, new('JcSwtImmutableImage', [send(l_originalImage, jm_getName, []), scall('JcSwtDeviceComponent', jm_createImage, [l_imageData])]))], [
                    do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_UNABLE), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
                    set(l_image, new('JcSwtImmutableImage', [send(l_originalImmutableImage, jm_getName, []), new('JcPostLoadSwtImmutableImageProcessor', [l_originalImmutableImage])]))])], [
                set(l_image, new('JcSwtImmutableImage', [send(l_originalImmutableImage, jm_getName, []), new('JcPostLoadSwtImmutableImageProcessor', [l_originalImmutableImage])]))])]),
        set(l_image, scall('JcSwtOpenGLESImageBridge', jm_addImage, [fld(this, f_openGLUtil), l_image])),
        ret(l_image)]).

    
jmethod('JcImageCopyUtil', i, jm_createImage2, [l_originalImage, l_width, l_height, l_mutable],
    [nop,
        local(l_originalImage2, l_originalImage),
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_originalImage)], []),
        local(l_image, null),
        if(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), [
            local(l_displayInfoSingleton, scall('JcDisplayInfoSingleton', jm_getInstance, [])),
            if(cmp(ge, send(l_originalImage, jm_getType, []), sf('JcOpenGLESImage', 'TYPE')), [
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [l_originalImage])),
                local(l_openGLESImageProperties, fld(l_openGLESImage, f_openGLESImageProperties)),
                local(l_openGLWidth, send(fld(l_openGLESImage, f_openGLBitmap), jm_getWidth, [])),
                local(l_openGLHeight, send(fld(l_openGLESImage, f_openGLBitmap), jm_getHeight, [])),
                set(fld(l_openGLESImageProperties, f_scaleX2), bin(d, div, conv(d, l_width), conv(d, l_openGLWidth))),
                set(fld(l_openGLESImageProperties, f_scaleX), fld(l_openGLESImageProperties, f_scaleX2)),
                set(fld(l_openGLESImageProperties, f_scaleY2), bin(d, div, conv(d, l_height), conv(d, l_openGLHeight))),
                set(fld(l_openGLESImageProperties, f_scaleY), fld(l_openGLESImageProperties, f_scaleY2)),
                set(fld(l_openGLESImageProperties, f_scaleX), bin(d, mul, fld(l_openGLESImageProperties, f_scaleX), 0.75)),
                set(fld(l_openGLESImageProperties, f_scaleY), bin(d, mul, fld(l_openGLESImageProperties, f_scaleY), 0.75)),
                if(ne(bin(i, rem, send(l_originalImage, jm_getHeight, []), 2), 0), [
                    set(fld(l_openGLESImageProperties, f_scaleX2), bin(d, add, fld(l_openGLESImageProperties, f_scaleX2), bin(d, div, 1.0, conv(d, l_openGLWidth)))),
                    set(fld(l_openGLESImageProperties, f_scaleY2), bin(d, add, fld(l_openGLESImageProperties, f_scaleY2), bin(d, div, 1.0, conv(d, l_openGLHeight))))], []),
                set(l_image, scall('JcSwtOpenGLESImageBridge', jm_asImage, [l_openGLESImage]))], [
                set(l_image, l_originalImage),
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [scall('JcSwtOpenGLESImageBridge', jm_addImage, [fld(this, f_openGLUtil), l_image])])),
                local(l_openGLESImageProperties, fld(l_openGLESImage, f_openGLESImageProperties)),
                set(fld(l_openGLESImageProperties, f_scaleX2), bin(d, div, conv(d, l_width), conv(d, send(l_openGLESImage, jm_getWidth, [])))),
                set(fld(l_openGLESImageProperties, f_scaleX), fld(l_openGLESImageProperties, f_scaleX2)),
                set(fld(l_openGLESImageProperties, f_scaleY2), bin(d, div, conv(d, l_height), conv(d, send(l_openGLESImage, jm_getHeight, [])))),
                set(fld(l_openGLESImageProperties, f_scaleY), fld(l_openGLESImageProperties, f_scaleY2)),
                if(send(send(l_image, jm_getName, []), jm_startsWith, [fld(this, f_INFORMATION)]), [
                    set(fld(l_openGLESImage, f_openGLESImageTranslate), new('JcOpenGLESDeviceImageTranslate', [])),
                    local(l_openGLESDeviceImageTranslate, fld(l_openGLESImage, f_openGLESImageTranslate)),
                    set(fld(l_openGLESDeviceImageTranslate, f_translateX), bin(d, div, bin(d, div, conv(d, send(l_displayInfoSingleton, jm_getLastWidth, [])), 1.4), fld(l_openGLESImageProperties, f_scaleX))),
                    set(fld(l_openGLESDeviceImageTranslate, f_translateY), bin(d, div, conv(d, bin(i, div, send(l_displayInfoSingleton, jm_getLastHeight, []), 4)), fld(l_openGLESImageProperties, f_scaleY))),
                    set(fld(l_openGLESImageProperties, f_scaleX), bin(d, mul, fld(l_openGLESImageProperties, f_scaleX), 0.25)),
                    set(fld(l_openGLESImageProperties, f_scaleY), bin(d, mul, fld(l_openGLESImageProperties, f_scaleY), 0.25))], [
                    set(fld(l_openGLESImageProperties, f_scaleX), bin(d, mul, fld(l_openGLESImageProperties, f_scaleX), 0.75)),
                    set(fld(l_openGLESImageProperties, f_scaleY), bin(d, mul, fld(l_openGLESImageProperties, f_scaleY), 0.75)),
                    if(send(send(l_image, jm_getName, []), jm_startsWith, [fld(this, f_LEADERBOARD)]), [
                        set(fld(l_openGLESImage, f_openGLESImageTranslate), new('JcOpenGLESDeviceImageTranslate', [])),
                        local(l_openGLESDeviceImageTranslate, fld(l_openGLESImage, f_openGLESImageTranslate)),
                        set(fld(l_openGLESDeviceImageTranslate, f_translateX), bin(d, div, conv(d, bin(i, div, neg(i, send(l_displayInfoSingleton, jm_getLastWidth, [])), 40)), fld(l_openGLESImageProperties, f_scaleX)))], []),
                    if(send(send(l_image, jm_getName, []), jm_startsWith, [fld(this, f_LEADERBOARD)]), [], [
                        set(fld(l_openGLESImageProperties, f_scaleX), 1.0),
                        set(fld(l_openGLESImageProperties, f_scaleY), 1.0)])]),
                set(l_image, scall('JcSwtOpenGLESImageBridge', jm_asImage, [l_openGLESImage]))])], [
            if(and(send(l_originalImage2, jm_isMutable, []), l_mutable), [
                local(l_originalMutableImage, l_originalImage2),
                if(ne(send(l_originalMutableImage, jm_getImage, []), null), [
                    local(l_imageData2, send(fld(l_originalMutableImage, f_image), jm_getImageData, [])),
                    local(l_imageData, send(l_imageData2, jm_scaledTo, [l_width, l_height])),
                    set(l_image, new('JcSwtMutableImage', [scall('JcSwtDeviceComponent', jm_createImage, [l_imageData])]))], [
                    set(l_image, new('JcSwtMutableImage', [send(l_originalMutableImage, jm_getName, []), new('JcPostLoadSwtMutableImageProcessor', [l_originalMutableImage])]))])], [
                local(l_originalImmutableImage, l_originalImage2),
                if(ne(send(l_originalImmutableImage, jm_getImage, []), null), [
                    local(l_imageData2, send(fld(l_originalImmutableImage, f_image), jm_getImageData, [])),
                    local(l_imageData, send(l_imageData2, jm_scaledTo, [l_width, l_height])),
                    set(l_image, new('JcSwtImmutableImage', [send(l_originalImage, jm_getName, []), scall('JcSwtDeviceComponent', jm_createImage, [l_imageData])]))], [
                    set(l_image, new('JcSwtImmutableImage', [send(l_originalImmutableImage, jm_getName, []), new('JcPostLoadSwtImmutableImageProcessor', [l_originalImmutableImage])]))])]),
            set(l_image, scall('JcSwtOpenGLESImageBridge', jm_addImage, [fld(this, f_openGLUtil), l_image]))]),
        ret(l_image)]).

    
jmethod('JcImageCopyUtil', i, jm_createImageScale, [l_originalImage, l_canvasScale, l_resize],
    [nop,
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_originalImage)], []),
        local(l_newWidth, conv(i, bin(d, mul, conv(d, send(l_originalImage, jm_getWidth, [])), l_canvasScale))),
        local(l_newHeight, conv(i, bin(d, mul, conv(d, send(l_originalImage, jm_getHeight, [])), l_canvasScale))),
        if(l_resize, [
            if(cmp(lt, l_newWidth, l_newHeight), [
                set(l_newWidth, l_newHeight)], []),
            if(cmp(lt, l_newHeight, l_newWidth), [
                set(l_newHeight, l_newWidth)], [])], []),
        local(l_image, send(this, jm_createImageWH, [l_originalImage, l_newWidth, l_newHeight, true])),
        if(send(l_image, jm_isMutable, []), [
            local(l_originalImageData, send(send(l_originalImage, jm_getImage, []), jm_getImageData, [])),
            local(l_mutableImage2, l_image),
            local(l_halfWidthDelta, bin(i, div, bin(i, sub, l_newWidth, send(l_originalImage, jm_getWidth, [])), 2)),
            local(l_halfHeightDelta, bin(i, div, bin(i, sub, l_newHeight, send(l_originalImage, jm_getHeight, [])), 2)),
            local(l_originalPixelArray, newarr([bin(i, mul, send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, []))], 0)),
            local(l_newPixelArray, newarr([bin(i, mul, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []))], 0)),
            local(l_width, send(l_originalImage, jm_getWidth, [])),
            local(l_height, send(l_originalImage, jm_getHeight, [])),
            for([local(l_i, 0)], cmp(lt, l_i, l_height), [do(pre(l_i, i, 1))], [
                do(send(l_originalImageData, jm_getPixels, [0, l_i, l_width, l_originalPixelArray, bin(i, mul, l_i, l_width)]))]),
            for([local(l_index, l_halfWidthDelta)], cmp(lt, l_index, l_width), [do(pre(l_index, i, 1))], [
                for([local(l_index2, l_halfHeightDelta)], cmp(lt, l_index2, l_height), [do(pre(l_index2, i, 1))], [
                    set(idx(l_newPixelArray, bin(i, add, l_index, bin(i, mul, l_index2, l_width))), idx(l_originalPixelArray, bin(i, add, bin(i, sub, l_index, l_halfWidthDelta), bin(i, mul, bin(i, sub, l_index2, l_halfHeightDelta), l_width))))])]),
            do(send(send(send(l_mutableImage2, jm_getImage, []), jm_getImageData, []), jm_setPixels, [0, 0, send(l_image, jm_getWidth, []), l_newPixelArray, 0])),
            ret(l_image)], [
            local(l_originalImmutableImage, l_image),
            local(l_originalImageData, send(send(l_originalImage, jm_getImage, []), jm_getImageData, [])),
            local(l_halfWidthDelta, bin(i, div, bin(i, sub, l_newWidth, send(l_originalImage, jm_getWidth, [])), 2)),
            local(l_halfHeightDelta, bin(i, div, bin(i, sub, l_newHeight, send(l_originalImage, jm_getHeight, [])), 2)),
            local(l_originalPixelArray, newarr([bin(i, mul, send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, []))], 0)),
            local(l_newPixelArray, newarr([bin(i, mul, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []))], 0)),
            local(l_width, send(l_originalImage, jm_getWidth, [])),
            local(l_height, send(l_originalImage, jm_getHeight, [])),
            for([local(l_i, 0)], cmp(lt, l_i, l_height), [do(pre(l_i, i, 1))], [
                do(send(l_originalImageData, jm_getPixels, [0, l_i, l_width, l_originalPixelArray, bin(i, mul, l_i, l_width)]))]),
            for([local(l_index, l_halfWidthDelta)], cmp(lt, l_index, l_width), [do(pre(l_index, i, 1))], [
                for([local(l_index2, l_halfHeightDelta)], cmp(lt, l_index2, l_height), [do(pre(l_index2, i, 1))], [
                    set(idx(l_newPixelArray, bin(i, add, l_index, bin(i, mul, l_index2, l_width))), idx(l_originalPixelArray, bin(i, add, bin(i, sub, l_index, l_halfWidthDelta), bin(i, mul, bin(i, sub, l_index2, l_halfHeightDelta), l_width))))])]),
            do(send(send(send(l_originalImmutableImage, jm_getImage, []), jm_getImageData, []), jm_setPixels, [0, 0, send(l_image, jm_getWidth, []), l_newPixelArray, 0])),
            ret(l_image)])]).

