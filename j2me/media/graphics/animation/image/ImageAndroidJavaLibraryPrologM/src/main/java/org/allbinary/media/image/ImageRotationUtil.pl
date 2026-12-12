% Generated Code Do Not Modify

jclass('JcImageRotationUtil', 'JObject', [], [f_matrix = null, f_anchor = 0], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_matrix), new('JcMatrix', [])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcImageRotationUtil', i, jm_createRotatedImage, [l_originalImage, l_rotationInDegrees],
    [nop,
        local(l_image, send(scall('JcImageCreationUtil', jm_getInstance, []), jm_createImageWH, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
        if(send(l_image, jm_isMutable, []), [
            local(l_bitmap, send(l_image, jm_getBitmap, [])),
            local(l_width, send(l_bitmap, jm_getWidth, [])),
            local(l_height, send(l_bitmap, jm_getHeight, [])),
            do(send(fld(this, f_matrix), jm_setRotate, [conv(d, l_rotationInDegrees), conv(d, bin(i, shr, l_width, 1)), conv(d, bin(i, shr, l_height, 1))])),
            local(l_canvas, send(l_image, jm_getCanvas, [])),
            do(send(l_canvas, jm_concat, [fld(this, f_matrix)])),
            do(send(send(l_image, jm_getGraphics, []), jm_drawImage, [l_originalImage, 0, 0, fld(this, f_anchor)])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

