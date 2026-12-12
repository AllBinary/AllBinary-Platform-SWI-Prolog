% Generated Code Do Not Modify

jclass('JcImageUtil', 'JObject', [], [f_commonStrings = null, f_commonSeps = null, f_IIOIMAGE_POOL_NAME = null, f_CREATE_BUFFERED_IMAGE = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageUtil', 'instance'), new('JcImageUtil', []))]).

    
jmethod('JcImageUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageUtil', 'instance'))]).

    
jmethod('JcImageUtil', s, jnew, [],
    [ret(alloc('JcImageUtil', jinit_JcImageUtil, [], false))]).

jmethod('JcImageUtil', i, jinit_JcImageUtil, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_IIOIMAGE_POOL_NAME), "IIOIMAGE_POOL_NAME"),
        set(fld(this, f_CREATE_BUFFERED_IMAGE), "createBufferedImage")]).

    
jmethod('JcImageUtil', i, jm_getDefaultConfiguration, [],
    [nop,
        local(l_ge, scall('JcGraphicsEnvironment', jm_getLocalGraphicsEnvironment, [])),
        local(l_gd, send(l_ge, jm_getDefaultScreenDevice, [])),
        ret(send(l_gd, jm_getDefaultConfiguration, []))]).

    
jmethod('JcImageUtil', i, jm_create, [l_width, l_height],
    [nop,
        local(l_graphicsConfiguration, send(this, jm_getDefaultConfiguration, [])),
        ret(send(l_graphicsConfiguration, jm_createCompatibleImage, [l_width, l_height, sf('JcTransparency', 'TRANSLUCENT')]))]).

    
jmethod('JcImageUtil', i, jm_createBufferedImageForResize, [l_bufferedImageArray, l_percent, l_scale],
    [nop,
        local(l_size, alen(l_bufferedImageArray)),
        local(l_scaledBufferedImageArray, newarr([l_size], null)),
        local(l_bufferedImage, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            local(l_newWidth, bin(i, div, bin(i, mul, send(l_bufferedImage, jm_getWidth, []), l_percent), 100)),
            local(l_newHeight, bin(i, div, bin(i, mul, send(l_bufferedImage, jm_getHeight, []), l_percent), 100)),
            set(idx(l_scaledBufferedImageArray, l_index), send(this, jm_createBufferedImage, [l_bufferedImage, l_newWidth, l_newHeight, l_scale]))]),
        ret(l_scaledBufferedImageArray)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage2, [l_bufferedImageArray, l_percent, l_scale],
    [nop,
        local(l_size, alen(l_bufferedImageArray)),
        local(l_scaledBufferedImageArray, newarr([l_size], null)),
        local(l_bufferedImage, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            local(l_newWidth, conv(i, bin(d, mul, conv(d, send(l_bufferedImage, jm_getWidth, [])), l_percent))),
            local(l_newHeight, conv(i, bin(d, mul, conv(d, send(l_bufferedImage, jm_getHeight, [])), l_percent))),
            set(idx(l_scaledBufferedImageArray, l_index), send(this, jm_createBufferedImage, [l_bufferedImage, l_newWidth, l_newHeight, l_scale]))]),
        ret(l_scaledBufferedImageArray)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage3, [l_bufferedImageArray, l_width, l_height, l_scale],
    [nop,
        local(l_size, alen(l_bufferedImageArray)),
        local(l_scaledBufferedImageArray, newarr([l_size], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_scaledBufferedImageArray, l_index), send(this, jm_createBufferedImage, [idx(l_bufferedImageArray, l_index), l_width, l_height, l_scale]))]),
        ret(l_scaledBufferedImageArray)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImageForSave, [l_bufferedImage, l_newWidth, l_newHeight],
    [nop,
        ret(send(this, jm_createBufferedImage, [l_bufferedImage, l_newWidth, l_newHeight, true]))]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage, [l_bufferedImage, l_newWidth, l_newHeight, l_scale],
    [nop,
        ret(send(this, jm_createBufferedImageAllowTranslate, [l_bufferedImage, l_newWidth, l_newHeight, l_scale, false]))]).

    
jmethod('JcImageUtil', i, jm_createBufferedImageAllowTranslate, [l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate],
    [nop,
        local(l_width, conv(d, send(l_bufferedImage, jm_getWidth, []))),
        local(l_height, conv(d, send(l_bufferedImage, jm_getHeight, []))),
        local(l_d_newWidth, conv(d, l_newWidth)),
        local(l_d_newHeight, conv(d, l_newHeight)),
        local(l_widthRatio, bin(d, div, l_d_newWidth, l_width)),
        local(l_heightRatio, bin(d, div, l_d_newHeight, l_height)),
        local(l_ratioX, 1.0),
        local(l_ratioY, 1.0),
        if(l_scale, [
            set(l_ratioX, l_widthRatio),
            set(l_ratioY, l_heightRatio)], []),
        local(l_affineTransform, scall('JcAffineTransform', jm_getScaleInstance, [l_ratioX, l_ratioY])),
        if(and(not(l_scale), l_allowTranslate), [
            local(l_dx, bin(d, div, bin(d, sub, conv(d, l_newWidth), l_width), 2.0)),
            local(l_dy, bin(d, div, bin(d, sub, conv(d, l_newHeight), l_height), 2.0)),
            do(send(l_affineTransform, jm_translate, [l_dx, l_dy]))], []),
        local(l_newBufferedImage, new('JcBufferedImage', [l_newWidth, l_newHeight, sf('JcBufferedImage', 'TYPE_INT_ARGB_PRE')])),
        local(l_graphics, send(l_newBufferedImage, jm_createGraphics, [])),
        do(send(l_graphics, jm_drawRenderedImage, [l_bufferedImage, l_affineTransform])),
        ret(l_newBufferedImage)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImageWithLargerCanvas, [l_bufferedImage, l_newWidth, l_newHeight],
    [nop,
        local(l_width, conv(d, send(l_bufferedImage, jm_getWidth, []))),
        local(l_height, conv(d, send(l_bufferedImage, jm_getHeight, []))),
        local(l_d_newWidth, conv(d, l_newWidth)),
        local(l_d_newHeight, conv(d, l_newHeight)),
        local(l_widthRatio, bin(d, div, l_d_newWidth, l_width)),
        local(l_heightRatio, bin(d, div, l_d_newHeight, l_height)),
        local(l_dx2, conv(i, bin(d, sub, conv(d, l_newWidth), l_width))),
        local(l_dy2, conv(i, bin(d, sub, conv(d, l_newHeight), l_height))),
        local(l_dx, bin(i, div, l_dx2, 2)),
        local(l_dy, bin(i, div, l_dy2, 2)),
        local(l_dx4, bin(i, div, l_dx2, 4)),
        local(l_dy4, bin(i, div, l_dy2, 4)),
        local(l_newBufferedImage, new('JcBufferedImage', [l_newWidth, l_newHeight, sf('JcBufferedImage', 'TYPE_INT_ARGB_PRE')])),
        local(l_graphics, send(l_newBufferedImage, jm_createGraphics, [])),
        do(send(l_graphics, jm_drawImage, [l_bufferedImage, l_dx4, l_dy4, null])),
        ret(l_newBufferedImage)]).

    
jmethod('JcImageUtil', i, jm_convertToBufferedImage, [l_toolkitImage],
    [nop,
        if(eq(l_toolkitImage, null), [
            ret(null)], []),
        local(l_bufferedImage, new('JcBufferedImage', [send(l_toolkitImage, jm_getWidth, [null]), send(l_toolkitImage, jm_getHeight, [null]), sf('JcBufferedImage', 'TYPE_INT_ARGB')])),
        local(l_g2d, send(l_bufferedImage, jm_createGraphics, [])),
        do(send(l_g2d, jm_drawImage, [l_toolkitImage, 0, 0, null])),
        do(send(l_g2d, jm_dispose, [])),
        ret(l_bufferedImage)]).

    
jmethod('JcImageUtil', i, jm_getBufferedImage, [l_image],
    [nop,
        local(l_bufferedImage, null),
        if(send(l_image, jm_isMutable, []), [
            local(l_j2seImage, l_image),
            set(l_bufferedImage, send(l_j2seImage, jm_getImage, []))], [
            local(l_j2seImage, l_image),
            set(l_bufferedImage, send(l_j2seImage, jm_getImage, []))]),
        ret(l_bufferedImage)]).

    
jmethod('JcImageUtil', i, jm_toString, [l_bufferedImage],
    [nop,
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [" BufferedImage -"])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(l_bufferedImage, jm_getWidth, [])])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [send(l_bufferedImage, jm_getHeight, [])])),
        do(send(l_stringBuffer, jm_append, [" Type: "])),
        do(send(l_stringBuffer, jm_appendint, [send(l_bufferedImage, jm_getType, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

