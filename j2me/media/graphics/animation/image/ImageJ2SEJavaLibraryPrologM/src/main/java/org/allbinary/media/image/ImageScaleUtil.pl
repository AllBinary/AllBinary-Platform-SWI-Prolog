% Generated Code Do Not Modify

jclass('JcImageScaleUtil', 'JObject', [], [f_imageUtil = null, f_imageJ2SEUtil = null, f_imageCreationUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, [])),
        set(fld(this, f_imageJ2SEUtil), scall('JcImageJ2SEUtil', jm_getInstance, [])),
        set(fld(this, f_imageCreationUtil), scall('JcImageCreationUtil', jm_getInstance, []))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage2, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached],
    [nop,
        ret(send(this, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, true]))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable],
    [nop,
        local(l_width, send(l_originalImage, jm_getWidth, [])),
        local(l_height, send(l_originalImage, jm_getHeight, [])),
        local(l_scaleX, bin(d, div, l_scaleNominatorX, l_scaleDenominatorX)),
        local(l_scaleY, bin(d, div, l_scaleNominatorY, l_scaleDenominatorY)),
        local(l_image, null),
        if(l_cached, [
            set(l_image, send(l_imageCache, jm_get, [send(send(this, jm_getClass, []), jm_getName, []), conv(i, bin(d, mul, conv(d, l_width), l_scaleX)), conv(i, bin(d, mul, conv(d, l_height), l_scaleY))]))], [
            set(l_image, send(l_imageCache, jm_get, ["createImage", conv(i, bin(d, mul, conv(d, l_width), l_scaleX)), conv(i, bin(d, mul, conv(d, l_height), l_scaleY))]))]),
        do(send(this, jm_scale, [l_originalImage, l_image, l_scaleX, l_scaleY, true])),
        ret(l_image)]).

    
jmethod('JcImageScaleUtil', i, jm_scale2, [l_originalImage, l_originalImageArray, l_ximageToShowArray, l_unused, l_scaleX, l_scaleY, l_maxScaleX, l_maxScaleY],
    [nop,
        if(or(cmp(gt, bin(d, mul, l_maxScaleX, conv(d, send(l_originalImage, jm_getWidth, []))), conv(d, send(idx(l_originalImageArray, 0), jm_getWidth, []))), cmp(gt, bin(d, mul, l_maxScaleY, conv(d, send(l_originalImage, jm_getHeight, []))), conv(d, send(idx(l_originalImageArray, 0), jm_getHeight, [])))), [
            set(idx(l_originalImageArray, 0), send(fld(this, f_imageCreationUtil), jm_createImage, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, []), l_maxScaleX, l_maxScaleY]))], []),
        do(send(this, jm_scale, [l_originalImage, idx(l_originalImageArray, 0), l_scaleX, l_scaleY, false]))]).

    
jmethod('JcImageScaleUtil', i, jm_scale, [l_originalImage, l_newMaxSizeImage, l_scaleX, l_scaleY, l_clear],
    [nop,
        local(l_bufferedImage, send(fld(this, f_imageUtil), jm_getBufferedImage, [l_originalImage])),
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_getBufferedImage, [l_newMaxSizeImage])),
        local(l_at, scall('JcAffineTransform', jm_getScaleInstance, [l_scaleX, l_scaleY])),
        local(l_g, send(l_newBufferedImage, jm_createGraphics, [])),
        if(l_clear, [
            do(send(l_g, jm_setBackground, [fld(fld(this, f_imageJ2SEUtil), f_TRANSPARENT_COLOR)])),
            do(send(l_g, jm_clearRect, [0, 0, send(l_newBufferedImage, jm_getWidth, []), send(l_newBufferedImage, jm_getHeight, [])]))], []),
        do(send(l_g, jm_drawRenderedImage, [l_bufferedImage, l_at])),
        do(send(l_g, jm_dispose, []))]).

