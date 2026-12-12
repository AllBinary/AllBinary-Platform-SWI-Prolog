% Generated Code Do Not Modify

jclass('JcImageScaleUtil', 'JObject', [], [f_playnUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_playnUtil), scall('JcHTMLPlaynUtil', jm_getInstance, []))]).

    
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
        ret(send(this, jm_createImageInternal, [l_originalImage, l_scaleX, l_scaleY]))]).

    
jmethod('JcImageScaleUtil', i, jm_createImageInternal, [l_originalImage, l_scaleX, l_scaleY],
    [nop,
        local(l_image, send(scall('JcImageCreationUtil', jm_getInstance, []), jm_createImageWH, [conv(i, bin(d, mul, conv(d, send(l_originalImage, jm_getWidth, [])), l_scaleX)), conv(i, bin(d, mul, conv(d, send(l_originalImage, jm_getHeight, [])), l_scaleY))])),
        if(send(l_image, jm_isMutable, []), [
            local(l_originalPlayNImage, null),
            if(send(l_originalImage, jm_isMutable, []), [
                local(l_originalHTMLImage, l_originalImage),
                set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))], [
                local(l_originalHTMLImage, l_originalImage),
                set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))]),
            local(l_htmlImage, l_image),
            local(l_canvasImage, send(l_htmlImage, jm_getImage, [])),
            local(l_canvas, send(fld(this, f_playnUtil), jm_getCanvas, [l_canvasImage])),
            do(send(l_canvas, jm_drawScale, [l_originalPlayNImage, 0, 0, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), 0, 0, send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

