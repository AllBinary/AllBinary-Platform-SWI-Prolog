% Generated Code Do Not Modify

jclass('JcImageSwtRotationUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_imageUtil = null, f_gameFeatureFactory = null, f_features = null, f_NO_COPY = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageSwtRotationUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageSwtRotationUtil', 'instance'), new('JcImageSwtRotationUtil', []))]).

    
jmethod('JcImageSwtRotationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageSwtRotationUtil', 'instance'))]).

    
jmethod('JcImageSwtRotationUtil', s, jnew, [],
    [ret(alloc('JcImageSwtRotationUtil', jinit_JcImageSwtRotationUtil, [], false))]).

jmethod('JcImageSwtRotationUtil', i, jinit_JcImageSwtRotationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, [])),
        set(fld(this, f_gameFeatureFactory), scall('JcGameFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, [])),
        set(fld(this, f_NO_COPY), "SWT should not copy images after initial loading as the alpha is not honored")]).

    
jmethod('JcImageSwtRotationUtil', i, jm_getRotatedImage, [l_bufferedImage, l_totalAngle],
    [nop,
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_bufferedImage)], []),
        ret(l_bufferedImage)]).

    
jmethod('JcImageSwtRotationUtil', i, jm_getRotatedImage2, [l_bufferedImage, l_newBufferedImage, l_gc, l_angle],
    [nop,
        if(not(send(fld(this, f_features), jm_isFeature, [fld(fld(this, f_gameFeatureFactory), f_POST_IMAGE_LOADING_MODIFICATION)])), [
            do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_NO_COPY), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            ret(l_bufferedImage)], []),
        ret(l_bufferedImage)]).

    
jmethod('JcImageSwtRotationUtil', i, jm_rotateImage, [l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle],
    [nop,
        ret(send(this, jm_getRotatedImage2, [l_originalSwtImage, l_newSwtImage, l_gc, l_totalAngle]))]).

    
jmethod('JcImageSwtRotationUtil', i, jm_getRotatedImageSWT, [l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle],
    [nop,
        ret(send(this, jm_getRotatedImage2, [l_bufferedImage, l_newSwtImage, l_gc, l_totalAngle]))]).

    
jmethod('JcImageSwtRotationUtil', i, jm_getRotatedImages, [l_bufferedImage, l_numberOfFrames, l_totalAngle],
    [nop,
        local(l_bufferedImageArray, newarr([l_numberOfFrames], null)),
        local(l_angle, 0),
        local(l_size, alen(l_bufferedImageArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_angle, bin(i, mul, bin(i, div, l_totalAngle, l_size), l_index)),
            set(idx(l_bufferedImageArray, l_index), send(this, jm_getRotatedImage, [l_bufferedImage, l_angle]))]),
        ret(l_bufferedImageArray)]).

    
jmethod('JcImageSwtRotationUtil', i, jm_createSpriteImage, [l_bufferedImageArray],
    [nop,
        local(l_columns, 9),
        local(l_rows, 0),
        local(l_size, alen(l_bufferedImageArray)),
        if(cmp(lt, l_size, l_columns), [
            set(l_columns, l_size)], []),
        set(l_rows, bin(i, div, l_size, l_columns)),
        if(ne(bin(i, rem, l_size, l_columns), 0), [
            do(pre(l_rows, i, 1))], []),
        local(l_firstBufferedImage, idx(l_bufferedImageArray, 0)),
        local(l_imageData, send(l_firstBufferedImage, jm_getImageData, [])),
        local(l_bufferedImage, send(fld(this, f_imageUtil), jm_create, [bin(i, mul, fld(l_imageData, f_width), l_columns), bin(i, mul, fld(l_imageData, f_height), l_rows)])),
        local(l_gc, new('JcGC', [l_bufferedImage])),
        do(send(l_gc, jm_setAntialias, [sf('JcSWT', 'ON')])),
        do(send(l_gc, jm_setInterpolation, [sf('JcSWT', 'HIGH')])),
        local(l_columnIndex, 0),
        local(l_rowIndex, 0),
        local(l_nextBufferedImage, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(and(ne(bin(i, div, l_index, 9), 0), eq(bin(i, rem, l_index, 9), 0)), [
                do(pre(l_rowIndex, i, 1)),
                set(l_columnIndex, 0)], []),
            set(l_nextBufferedImage, idx(l_bufferedImageArray, l_index)),
            set(l_imageData, send(l_nextBufferedImage, jm_getImageData, [])),
            do(send(l_gc, jm_drawImage, [l_bufferedImage, 0, 0, fld(send(l_bufferedImage, jm_getBounds, []), f_width), fld(send(l_bufferedImage, jm_getBounds, []), f_height), bin(i, mul, fld(l_imageData, f_width), l_columnIndex), bin(i, mul, fld(l_imageData, f_height), l_rowIndex), fld(l_imageData, f_width), fld(l_imageData, f_height)])),
            do(pre(l_columnIndex, i, 1))]),
        do(send(l_gc, jm_dispose, [])),
        ret(l_bufferedImage)]).

