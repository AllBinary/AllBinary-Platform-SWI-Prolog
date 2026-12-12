% Generated Code Do Not Modify

jclass('JcChangedPixelsUtil', 'JObject', [], [], ['START_X' = 0, 'START_Y' = 0, 'OFFSET' = 0, 'SCAN_SIZE' = 0, 'CLEAR_INT_ARRAY' = null], 'org.allbinary.media.image.comparison', class).

jmethod('JcChangedPixelsUtil', s, jclinit, [],
    [nop,
        set(sf('JcChangedPixelsUtil', 'START_X'), 0),
        set(sf('JcChangedPixelsUtil', 'START_Y'), 0),
        set(sf('JcChangedPixelsUtil', 'OFFSET'), 0),
        set(sf('JcChangedPixelsUtil', 'SCAN_SIZE'), 0),
        set(sf('JcChangedPixelsUtil', 'CLEAR_INT_ARRAY'), newarr([bin(i, mul, 1800, 1600)], 0))]).

    
jmethod('JcChangedPixelsUtil', s, jnew, [],
    [ret(alloc('JcChangedPixelsUtil', jinit_JcChangedPixelsUtil, [], false))]).

jmethod('JcChangedPixelsUtil', i, jinit_JcChangedPixelsUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcChangedPixelsUtil', s, jm_generateBufferedImageChacheables, [l_imageComparisonInfo],
    [nop,
        local(l_bufferedImageCacheables, null),
        local(l_originalBufferedImage, idx(send(l_imageComparisonInfo, jm_getBufferedImages, []), 0)),
        set(l_bufferedImageCacheables, newarr([2], null)),
        local(l_bufferedImageInfo, scall('JcBufferedImageInfoFactory', jm_getInstance, [fld(l_imageComparisonInfo, f_imageWidth), fld(l_imageComparisonInfo, f_imageHeight), send(l_originalBufferedImage, jm_getType, [])])),
        local(l_poolInterface, scall('JcBufferedImagePoolSingleton', jm_getInstance, [])),
        for([local(l_index, 0)], cmp(lt, l_index, alen(l_bufferedImageCacheables)), [do(pre(l_index, i, 1))], [
            local(l_bufferedImageCacheable, send(l_poolInterface, jm_remove, [l_bufferedImageInfo])),
            set(idx(l_bufferedImageCacheables, l_index), l_bufferedImageCacheable),
            do(send(send(idx(l_bufferedImageCacheables, l_index), jm_getBufferedImage, []), jm_setRGB, [sf('JcChangedPixelsUtil', 'START_X'), sf('JcChangedPixelsUtil', 'START_Y'), send(l_bufferedImageInfo, jm_getWidth, []), send(l_bufferedImageInfo, jm_getHeight, []), sf('JcChangedPixelsUtil', 'CLEAR_INT_ARRAY'), sf('JcChangedPixelsUtil', 'OFFSET'), sf('JcChangedPixelsUtil', 'SCAN_SIZE')]))]),
        local(l_vector, send(l_imageComparisonInfo, jm_getNonMatchingPixelVector, [])),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_pixelDelta, send(l_vector, jm_get, [l_index])),
            if(eq(send(l_pixelDelta, jm_getColorDelta, []), null), [
                do(rt(print, [str("ColorDelta")])),
                do(scall('JcSystem', jm_exit, [0]))], []),
            do(send(send(idx(l_bufferedImageCacheables, 0), jm_getBufferedImage, []), jm_setRGB, [send(send(l_pixelDelta, jm_getPoint, []), jm_getX, []), send(send(l_pixelDelta, jm_getPoint, []), jm_getY, []), send(send(l_pixelDelta, jm_getColorDelta, []), jm_getRgb1, [])])),
            do(send(send(idx(l_bufferedImageCacheables, 1), jm_getBufferedImage, []), jm_setRGB, [send(send(l_pixelDelta, jm_getPoint, []), jm_getX, []), send(send(l_pixelDelta, jm_getPoint, []), jm_getY, []), send(send(l_pixelDelta, jm_getColorDelta, []), jm_getRgb2, [])]))]),
        ret(l_bufferedImageCacheables)]).

