% Generated Code Do Not Modify

jclass('JcImageScaleUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_imageCopyUtil = null, f_gameFeatureFactory = null, f_features = null, f_NO_COPY = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageScaleUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageScaleUtil', 'instance'), new('JcImageScaleUtil', []))]).

    
jmethod('JcImageScaleUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageScaleUtil', 'instance'))]).

    
jmethod('JcImageScaleUtil', s, jnew, [],
    [ret(alloc('JcImageScaleUtil', jinit_JcImageScaleUtil, [], false))]).

jmethod('JcImageScaleUtil', i, jinit_JcImageScaleUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageCopyUtil), scall('JcImageCopyUtil', jm_getInstance, [])),
        set(fld(this, f_gameFeatureFactory), scall('JcGameFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, [])),
        set(fld(this, f_NO_COPY), "SWT should not copy images after initial loading as the alpha is not honored")]).

    
jmethod('JcImageScaleUtil', i, jm_createImage2, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached],
    [nop,
        ret(send(this, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, true]))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable],
    [nop,
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_originalImage)], []),
        local(l_width, send(l_originalImage, jm_getWidth, [])),
        local(l_height, send(l_originalImage, jm_getHeight, [])),
        local(l_scaleX, bin(d, div, l_scaleNominatorX, l_scaleDenominatorX)),
        local(l_scaleY, bin(d, div, l_scaleNominatorY, l_scaleDenominatorY)),
        local(l_scaledImage, send(fld(this, f_imageCopyUtil), jm_createImageWH, [l_originalImage, conv(i, bin(d, mul, l_scaleX, conv(d, l_width))), conv(i, bin(d, mul, l_scaleY, conv(d, l_height))), l_mutable])),
        ret(l_scaledImage)]).

    
jmethod('JcImageScaleUtil', i, jm_scale2, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY],
    [nop,
        do(send(this, jm_scale, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, true]))]).

    
jmethod('JcImageScaleUtil', i, jm_scale, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY, l_mutable],
    [nop,
        local(l_width, send(l_originalImage, jm_getWidth, [])),
        local(l_height, send(l_originalImage, jm_getHeight, [])),
        local(l_scaledImage, send(fld(this, f_imageCopyUtil), jm_createImageWH, [l_originalImage, conv(i, bin(d, mul, l_scaleX, conv(d, l_width))), conv(i, bin(d, mul, l_scaleY, conv(d, l_height))), l_mutable])),
        set(idx(l_originalImageArray, 0), l_scaledImage)]).

