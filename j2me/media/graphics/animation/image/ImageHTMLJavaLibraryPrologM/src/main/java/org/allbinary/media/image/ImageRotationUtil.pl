% Generated Code Do Not Modify

jclass('JcImageRotationUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageRotationUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageRotationUtil', 'instance'), new('JcImageRotationUtil', []))]).

    
jmethod('JcImageRotationUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageRotationUtil', 'instance'))]).

    
jmethod('JcImageRotationUtil', s, jnew, [],
    [ret(alloc('JcImageRotationUtil', jinit_JcImageRotationUtil, [], false))]).

jmethod('JcImageRotationUtil', i, jinit_JcImageRotationUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageRotationUtil', i, jm_createRotatedImage, [l_originalImage, l_rotationInDegrees],
    [nop,
        local(l_image, send(scall('JcImageCreationUtil', jm_getInstance, []), jm_getInstance, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
        if(send(l_image, jm_isMutable, []), [
            local(l_originalPlayNImage, null),
            if(send(l_originalImage, jm_isMutable, []), [
                local(l_originalHTMLImage, l_originalImage),
                set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))], [
                local(l_originalHTMLImage, l_originalImage),
                set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))]),
            local(l_htmlImage, l_image),
            local(l_canvasImage, send(l_htmlImage, jm_getImage, [])),
            local(l_canvasSurface, send(l_htmlImage, jm_getCanvasSurface, [l_canvasImage])),
            do(send(l_canvasSurface, jm_translate, [bin(i, div, send(l_originalPlayNImage, jm_width, []), 2), bin(i, div, send(l_originalPlayNImage, jm_height, []), 2)])),
            do(send(l_canvasSurface, jm_rotate, [conv(d, rt(math_toRadians, [l_rotationInDegrees]))])),
            do(send(l_canvasSurface, jm_drawImage, [l_originalPlayNImage, bin(i, div, neg(i, send(l_originalPlayNImage, jm_width, [])), 2), bin(i, div, neg(i, send(l_originalPlayNImage, jm_height, [])), 2)])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

