% Generated Code Do Not Modify

jclass('JcImageScaleUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_anchor = 0, f_imageBasicArrayList = null, f_scaledImageBasicArrayList = null, f_scaleXBasicArrayList = null, f_scaleYBasicArrayList = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_imageBasicArrayList), new('JcBasicArrayListD', [])),
        set(fld(this, f_scaledImageBasicArrayList), new('JcBasicArrayListD', [])),
        set(fld(this, f_scaleXBasicArrayList), new('JcBasicArrayListD', [])),
        set(fld(this, f_scaleYBasicArrayList), new('JcBasicArrayListD', []))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage2, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached],
    [nop,
        ret(send(this, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, true]))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage3, [l_imageCache, l_originalImage, l_scaleNominatorX, l_scaleDenominatorX, l_scaleNominatorY, l_scaleDenominatorY, l_cached, l_mutable],
    [nop,
        local(l_scaleX, bin(d, div, l_scaleNominatorX, l_scaleDenominatorX)),
        local(l_scaleY, bin(d, div, l_scaleNominatorY, l_scaleDenominatorY)),
        ret(send(this, jm_createImage, [l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached]))]).

    
jmethod('JcImageScaleUtil', i, jm_createImage, [l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_cached],
    [nop,
        local(l_originalAndroidImage, l_originalImage),
        local(l_originalBitmap, send(l_originalAndroidImage, jm_getBitmap, [])),
        local(l_width, conv(i, bin(d, mul, conv(d, send(l_originalBitmap, jm_getWidth, [])), l_scaleX))),
        local(l_height, conv(i, bin(d, mul, conv(d, send(l_originalBitmap, jm_getHeight, [])), l_scaleY))),
        local(l_index, send(fld(this, f_imageBasicArrayList), jm_indexOf, [l_originalImage])),
        local(l_alreadyAvailable, false),
        if(cmp(ge, l_index, 0), [
            local(l_scaleX2Float, send(fld(this, f_scaleXBasicArrayList), jm_get, [l_index])),
            local(l_scaleX2, send(l_scaleX2Float, jm_floatValue, [])),
            local(l_scaleY2Float, send(fld(this, f_scaleYBasicArrayList), jm_get, [l_index])),
            local(l_scaleY2, send(l_scaleY2Float, jm_floatValue, [])),
            if(and(eq(l_scaleX2, l_scaleX), eq(l_scaleY2, l_scaleY)), [
                set(l_alreadyAvailable, true)], [])], []),
        if(l_alreadyAvailable, [
            ret(send(fld(this, f_scaledImageBasicArrayList), jm_get, [l_index]))], [
            local(l_scaledImage, send(this, jm_getScaledImage, [l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached])),
            do(send(fld(this, f_imageBasicArrayList), jm_add, [l_originalImage])),
            do(send(fld(this, f_scaledImageBasicArrayList), jm_add, [l_scaledImage])),
            do(send(fld(this, f_scaleXBasicArrayList), jm_add, [l_scaleX])),
            do(send(fld(this, f_scaleYBasicArrayList), jm_add, [l_scaleY])),
            ret(l_scaledImage)])]).

    
jmethod('JcImageScaleUtil', i, jm_getScaledImage, [l_imageCache, l_originalImage, l_scaleX, l_scaleY, l_width, l_height, l_cached],
    [nop,
        local(l_image, sf('JcNullImage', 'NULL_IMAGE')),
        if(l_cached, [
            set(l_image, send(l_imageCache, jm_get, [send(send(this, jm_getClass, []), jm_getName, []), l_width, l_height]))], [
            set(l_image, send(l_imageCache, jm_get, [fld(fld(this, f_commonStrings), f_CREATE_IMAGE), l_width, l_height]))]),
        if(send(l_image, jm_isMutable, []), [
            local(l_matrix, new('JcMatrix', [])),
            do(send(this, jm_scale, [l_image, l_matrix, l_scaleX, l_scaleY])),
            do(send(send(l_image, jm_getGraphics, []), jm_drawImage, [l_originalImage, 0, 0, fld(this, f_anchor)])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

    
jmethod('JcImageScaleUtil', i, jm_scale, [l_image, l_matrix, l_scaleX, l_scaleY],
    [nop,
        do(send(l_matrix, jm_setScale, [l_scaleX, l_scaleY])),
        local(l_canvas, send(l_image, jm_getCanvas, [])),
        do(send(l_canvas, jm_concat, [l_matrix]))]).

