% Generated Code Do Not Modify

jclass('JcImageJ2MEScaleUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageJ2MEScaleUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageJ2MEScaleUtil', 'instance'), new('JcImageJ2MEScaleUtil', []))]).

    
jmethod('JcImageJ2MEScaleUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageJ2MEScaleUtil', 'instance'))]).

    
jmethod('JcImageJ2MEScaleUtil', s, jnew, [],
    [ret(alloc('JcImageJ2MEScaleUtil', jinit_JcImageJ2MEScaleUtil, [], false))]).

jmethod('JcImageJ2MEScaleUtil', i, jinit_JcImageJ2MEScaleUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcImageJ2MEScaleUtil', i, jm_scaleArray, [l_images, l_width, l_height],
    [nop,
        local(l_scaledImages, newarr([alen(l_images)], null)),
        for([local(l_index, alen(l_images))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(idx(l_scaledImages, l_index), send(this, jm_scale, [idx(l_images, l_index), l_width, l_height]))]),
        ret(l_scaledImages)]).

    
jmethod('JcImageJ2MEScaleUtil', i, jm_scale, [l_image, l_width, l_height],
    [nop,
        local(l_originalPlayNImage, null),
        if(send(l_image, jm_isMutable, []), [
            local(l_originalHTMLImage, l_image),
            set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))], [
            local(l_originalHTMLImage, l_image),
            set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))]),
        local(l_scaledImage, scall('JcImage', jm_createImageWH, [l_width, l_height])),
        local(l_htmlImage, l_scaledImage),
        local(l_scaledPlayNImage, send(l_htmlImage, jm_getImage, [])),
        local(l_canvas, send(send(scall('JcPlayN', jm_getInstance, []), jm_graphics, []), jm_get, [l_scaledPlayNImage])),
        do(send(l_canvas, jm_drawScale, [l_originalPlayNImage, 0, 0, send(l_scaledImage, jm_getWidth, []), send(l_scaledImage, jm_getHeight, []), 0, 0, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, [])])),
        ret(l_scaledImage)]).

