% Generated Code Do Not Modify

jclass('JcMirrorImageUtil', 'JObject', [], [f_logUtil = null, f_imageUtil = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcMirrorImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcMirrorImageUtil', 'instance'), new('JcMirrorImageUtil', []))]).

    
jmethod('JcMirrorImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMirrorImageUtil', 'instance'))]).

    
jmethod('JcMirrorImageUtil', s, jnew, [],
    [ret(alloc('JcMirrorImageUtil', jinit_JcMirrorImageUtil, [], false))]).

jmethod('JcMirrorImageUtil', i, jinit_JcMirrorImageUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, []))]).

    
jmethod('JcMirrorImageUtil', i, jm_getImage, [l_bufferedImage, l_verticle, l_horizontal],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Starting", this, "getImage"])),
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_create, [send(l_bufferedImage, jm_getWidth, [null]), send(l_bufferedImage, jm_getHeight, [null])])),
        local(l_g, send(l_newBufferedImage, jm_createGraphics, [])),
        if(l_verticle, [
            local(l_tx, scall('JcAffineTransform', jm_getScaleInstance, [1, neg(i, 1)])),
            do(send(l_tx, jm_translate, [0, neg(i, send(l_bufferedImage, jm_getHeight, [null]))])),
            local(l_op, new('JcAffineTransformOp', [l_tx, sf('JcAffineTransformOp', 'TYPE_NEAREST_NEIGHBOR')])),
            set(l_bufferedImage, send(l_op, jm_filter, [l_bufferedImage, null]))], []),
        if(l_horizontal, [
            local(l_tx, scall('JcAffineTransform', jm_getScaleInstance, [neg(i, 1), 1])),
            do(send(l_tx, jm_translate, [neg(i, send(l_bufferedImage, jm_getWidth, [null])), 0])),
            local(l_op, new('JcAffineTransformOp', [l_tx, sf('JcAffineTransformOp', 'TYPE_NEAREST_NEIGHBOR')])),
            set(l_bufferedImage, send(l_op, jm_filter, [l_bufferedImage, null]))], []),
        do(send(l_g, jm_drawImage, [l_bufferedImage, 0, 0, send(l_bufferedImage, jm_getWidth, [null]), send(l_bufferedImage, jm_getHeight, [null]), null])),
        do(send(l_g, jm_dispose, [])),
        ret(l_newBufferedImage)]).

    
jmethod('JcMirrorImageUtil', i, jm_getImages, [l_bufferedImage, l_verticle, l_horizontal],
    [nop,
        local(l_width, send(l_bufferedImage, jm_getWidth, [])),
        local(l_height, send(l_bufferedImage, jm_getHeight, [])),
        local(l_cellHeight, l_height),
        local(l_cellWidth, l_height),
        local(l_numberOfFramesPerOrientation, bin(i, div, l_width, l_cellWidth)),
        local(l_numberOfFrames, l_numberOfFramesPerOrientation),
        if(l_verticle, [
            set(l_numberOfFrames, bin(i, mul, l_numberOfFrames, 2))], []),
        if(l_horizontal, [
            set(l_numberOfFrames, bin(i, mul, l_numberOfFrames, 2))], []),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("numberOfFramesPerOrientation: "), str(l_numberOfFramesPerOrientation))), str(" numberOfFrames: "))), str(l_numberOfFrames)), this, "getImages"])),
        local(l_bufferedImageArray, newarr([l_numberOfFrames], null)),
        local(l_y, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfFramesPerOrientation), [do(pre(l_index, i, 1))], [
            local(l_x, bin(i, mul, l_index, l_cellWidth)),
            set(idx(l_bufferedImageArray, l_index), send(l_bufferedImage, jm_getSubimage, [l_x, l_y, l_cellWidth, l_cellHeight]))]),
        for([local(l_index, 0)], cmp(lt, l_index, l_numberOfFramesPerOrientation), [do(pre(l_index, i, 1))], [
            set(idx(l_bufferedImageArray, bin(i, add, l_index, l_numberOfFramesPerOrientation)), send(this, jm_getImage, [idx(l_bufferedImageArray, l_index), l_verticle, l_horizontal]))]),
        ret(l_bufferedImageArray)]).

