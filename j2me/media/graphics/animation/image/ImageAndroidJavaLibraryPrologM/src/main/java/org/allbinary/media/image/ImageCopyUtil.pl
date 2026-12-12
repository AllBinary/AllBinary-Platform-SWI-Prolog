% Generated Code Do Not Modify

jclass('JcImageCopyUtil', 'JObject', [], [f_logUtil = null, f_imageCreationUtil = null, f_anchor = 0], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageCopyUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageCopyUtil', 'instance'), new('JcImageCopyUtil', []))]).

    
jmethod('JcImageCopyUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCopyUtil', 'instance'))]).

    
jmethod('JcImageCopyUtil', s, jnew, [],
    [ret(alloc('JcImageCopyUtil', jinit_JcImageCopyUtil, [], false))]).

jmethod('JcImageCopyUtil', i, jinit_JcImageCopyUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_imageCreationUtil), scall('JcImageCreationUtil', jm_getInstance, [])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT'))]).

    
jmethod('JcImageCopyUtil', i, jm_createImageForRotation, [l_originalImage],
    [nop,
        ret(send(this, jm_createImage, [l_originalImage]))]).

    
jmethod('JcImageCopyUtil', i, jm_createImage, [l_originalImage],
    [nop,
        local(l_image, send(fld(this, f_imageCreationUtil), jm_createImageWH, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
        if(send(l_image, jm_isMutable, []), [
            do(send(send(l_image, jm_getGraphics, []), jm_drawImage, [l_originalImage, 0, 0, fld(this, f_anchor)])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

    
jmethod('JcImageCopyUtil', i, jm_createImageScale, [l_originalImage, l_canvasScale, l_resize],
    [nop,
        local(l_newWidth, conv(i, bin(d, mul, conv(d, send(l_originalImage, jm_getWidth, [])), l_canvasScale))),
        local(l_newHeight, conv(i, bin(d, mul, conv(d, send(l_originalImage, jm_getHeight, [])), l_canvasScale))),
        if(l_resize, [
            if(cmp(lt, l_newWidth, l_newHeight), [
                set(l_newWidth, l_newHeight)], []),
            if(cmp(lt, l_newHeight, l_newWidth), [
                set(l_newHeight, l_newWidth)], [])], []),
        local(l_image, send(fld(this, f_imageCreationUtil), jm_createImageWH, [l_newWidth, l_newHeight])),
        if(send(l_image, jm_isMutable, []), [
            local(l_halfWidthDelta, bin(i, div, bin(i, sub, l_newWidth, send(l_originalImage, jm_getWidth, [])), 2)),
            local(l_halfHeightDelta, bin(i, div, bin(i, sub, l_newHeight, send(l_originalImage, jm_getHeight, [])), 2)),
            local(l_graphics, send(l_image, jm_getGraphics, [])),
            do(send(l_graphics, jm_drawImage, [l_originalImage, l_halfWidthDelta, l_halfHeightDelta, fld(this, f_anchor)])),
            ret(l_image)], [
            throw(new('JcException', ["Not Mutable"]))])]).

