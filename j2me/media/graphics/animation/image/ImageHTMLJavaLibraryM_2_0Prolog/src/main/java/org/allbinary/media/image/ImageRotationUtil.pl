% Generated Code Do Not Modify

jclass('JcImageRotationUtil', 'JObject', [], [f_playnUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_playnUtil), scall('JcHTMLPlaynUtil', jm_getInstance, []))]).

    
jmethod('JcImageRotationUtil', i, jm_rotateImage, [l_originalImage, l_image, l_totalAngle],
    [nop,
        if(send(l_image, jm_isMutable, []), [
            local(l_htmlImage, l_image),
            local(l_canvasImage, send(l_htmlImage, jm_getImage, [])),
            local(l_canvas, send(fld(this, f_playnUtil), jm_getCanvas, [l_canvasImage])),
            do(send(l_canvas, jm_save, [])),
            do(send(l_canvas, jm_clear, [])),
            do(send(l_canvas, jm_translate, [bin(i, div, send(l_originalImage, jm_getWidth, []), 2), bin(i, div, send(l_originalImage, jm_getHeight, []), 2)])),
            local(l_image2, send(this, jm_rotateImageCanvasSurface, [l_originalImage, l_image, l_canvas, l_totalAngle])),
            do(send(this, jm_drawImage, [l_originalImage, l_image, l_canvas])),
            do(send(l_canvas, jm_restore, [])),
            ret(l_image2)], [
            ret(null)])]).

    
jmethod('JcImageRotationUtil', i, jm_rotateImageCanvasSurfaceClear, [l_originalImage, l_image, l_canvasSurface, l_totalAngle],
    [nop,
        if(send(l_image, jm_isMutable, []), [
            do(send(l_canvasSurface, jm_translate, [bin(i, div, neg(i, send(l_originalImage, jm_getWidth, [])), 2), bin(i, div, neg(i, send(l_originalImage, jm_getHeight, [])), 2)])),
            do(send(l_canvasSurface, jm_clear, [])),
            do(send(l_canvasSurface, jm_translate, [bin(i, div, send(l_originalImage, jm_getWidth, []), 2), bin(i, div, send(l_originalImage, jm_getHeight, []), 2)])),
            ret(send(this, jm_rotateImageCanvasSurface, [l_originalImage, l_image, l_canvasSurface, l_totalAngle]))], [
            ret(null)])]).

    
jmethod('JcImageRotationUtil', i, jm_rotateImageCanvasSurface, [l_originalImage, l_image, l_canvasSurface, l_totalAngle],
    [nop,
        if(send(l_image, jm_isMutable, []), [
            do(send(l_canvasSurface, jm_rotate, [conv(d, rt(math_toRadians, [l_totalAngle]))])),
            ret(l_image)], [
            ret(null)])]).

    
jmethod('JcImageRotationUtil', i, jm_drawImage, [l_originalImage, l_image, l_canvasSurface],
    [nop,
        local(l_originalPlayNImage, null),
        if(send(l_originalImage, jm_isMutable, []), [
            local(l_originalHTMLImage, l_originalImage),
            set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))], [
            local(l_originalHTMLImage, l_originalImage),
            set(l_originalPlayNImage, send(l_originalHTMLImage, jm_getImage, []))]),
        do(send(l_canvasSurface, jm_draw, [l_originalPlayNImage, bin(i, div, neg(i, send(l_originalImage, jm_getWidth, [])), 2), bin(i, div, neg(i, send(l_originalImage, jm_getHeight, [])), 2)]))]).

    
jmethod('JcImageRotationUtil', i, jm_createRotatedImage, [l_originalImage, l_rotationInDegrees],
    [nop,
        local(l_image, send(scall('JcImageCreationUtil', jm_getInstance, []), jm_createImageWH, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
        local(l_rotatedImage, send(this, jm_rotateImage, [l_originalImage, l_image, l_rotationInDegrees])),
        if(eq(l_rotatedImage, null), [
            throw(new('JcException', ["Not Mutable"]))], []),
        ret(l_rotatedImage)]).

