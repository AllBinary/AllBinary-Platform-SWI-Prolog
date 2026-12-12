% Generated Code Do Not Modify

jclass('JcImageUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_commonSeps = null, f_IIOIMAGE_POOL_NAME = null, f_CREATE_BUFFERED_IMAGE = null], ['instance' = null], 'org.allbinary.media.image', class).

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
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_IIOIMAGE_POOL_NAME), "IIOIMAGE_POOL_NAME"),
        set(fld(this, f_CREATE_BUFFERED_IMAGE), "createBufferedImage"),
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcImageUtil', i, jm_create, [l_width, l_height],
    [nop,
        local(l_display, send(sf('JcBareMain', 'shell'), jm_getDisplay, [])),
        ret(new('JcEclipseImage', [l_display, l_width, l_height]))]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage, [l_bufferedImageArray, l_percent, l_scale],
    [nop,
        local(l_size, alen(l_bufferedImageArray)),
        local(l_scaledBufferedImageArray, newarr([l_size], null)),
        local(l_bufferedImage, null),
        local(l_imageData, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            set(l_imageData, send(l_bufferedImage, jm_getImageData, [])),
            local(l_newWidth, bin(i, div, bin(i, mul, fld(l_imageData, f_width), l_percent), 100)),
            local(l_newHeight, bin(i, div, bin(i, mul, fld(l_imageData, f_height), l_percent), 100)),
            set(idx(l_scaledBufferedImageArray, l_index), send(this, jm_createBufferedImage5, [l_bufferedImage, l_newWidth, l_newHeight, l_scale]))]),
        ret(l_scaledBufferedImageArray)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage2, [l_bufferedImageArray, l_percent, l_scale],
    [nop,
        local(l_size, alen(l_bufferedImageArray)),
        local(l_scaledBufferedImageArray, newarr([l_size], null)),
        local(l_bufferedImage, null),
        local(l_imageData, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_bufferedImage, idx(l_bufferedImageArray, l_index)),
            set(l_imageData, send(l_bufferedImage, jm_getImageData, [])),
            local(l_newWidth, conv(i, bin(d, mul, conv(d, fld(l_imageData, f_width)), l_percent))),
            local(l_newHeight, conv(i, bin(d, mul, conv(d, fld(l_imageData, f_height)), l_percent))),
            set(idx(l_scaledBufferedImageArray, l_index), send(this, jm_createBufferedImage5, [l_bufferedImage, l_newWidth, l_newHeight, l_scale]))]),
        ret(l_scaledBufferedImageArray)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage3, [l_bufferedImageArray, l_width, l_height, l_scale],
    [nop,
        local(l_size, alen(l_bufferedImageArray)),
        local(l_scaledBufferedImageArray, newarr([l_size], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_scaledBufferedImageArray, l_index), send(this, jm_createBufferedImage5, [idx(l_bufferedImageArray, l_index), l_width, l_height, l_scale]))]),
        ret(l_scaledBufferedImageArray)]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage4, [l_bufferedImage, l_newWidth, l_newHeight],
    [nop,
        ret(send(this, jm_createBufferedImage5, [l_bufferedImage, l_newWidth, l_newHeight, true]))]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage5, [l_bufferedImage, l_newWidth, l_newHeight, l_scale],
    [nop,
        ret(send(this, jm_createBufferedImage6, [l_bufferedImage, l_newWidth, l_newHeight, l_scale, false]))]).

    
jmethod('JcImageUtil', i, jm_createBufferedImage6, [l_bufferedImage, l_newWidth, l_newHeight, l_scale, l_allowTranslate],
    [nop,
        local(l_imageData, send(l_bufferedImage, jm_getImageData, [])),
        local(l_width, conv(d, fld(l_imageData, f_width))),
        local(l_height, conv(d, fld(l_imageData, f_height))),
        local(l_d_newWidth, conv(d, l_newWidth)),
        local(l_d_newHeight, conv(d, l_newHeight)),
        local(l_widthRatio, bin(d, div, l_d_newWidth, l_width)),
        local(l_heightRatio, bin(d, div, l_d_newHeight, l_height)),
        local(l_ratioX, 1.0),
        local(l_ratioY, 1.0),
        if(l_scale, [
            set(l_ratioX, l_widthRatio),
            set(l_ratioY, l_heightRatio)], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_appendfloat, [l_width]), jm_append, [fld(fld(this, f_commonSeps), f_FORWARD_SLASH)]), jm_appendfloat, [l_height]), jm_append, [fld(fld(this, f_commonSeps), f_COLON)]), jm_appendint, [l_newWidth]), jm_append, [fld(fld(this, f_commonSeps), f_FORWARD_SLASH)]), jm_appendint, [l_newHeight]), jm_append, [fld(fld(this, f_commonSeps), f_COLON)]), jm_appendfloat, [l_widthRatio]), jm_append, [fld(fld(this, f_commonSeps), f_FORWARD_SLASH)]), jm_appendfloat, [l_heightRatio]), jm_toString, []), this, fld(this, f_CREATE_BUFFERED_IMAGE)])),
        local(l_dx, 0.0),
        local(l_dy, 0.0),
        if(and(not(l_scale), l_allowTranslate), [
            set(l_dx, bin(d, div, bin(d, sub, conv(d, l_newWidth), l_width), 2.0)),
            set(l_dy, bin(d, div, bin(d, sub, conv(d, l_newHeight), l_height), 2.0)),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Translate dx: "]), jm_appendfloat, [l_dx]), jm_append, [" dy: "]), jm_appendfloat, [l_dy]), jm_toString, []), this, fld(this, f_CREATE_BUFFERED_IMAGE)]))], []),
        local(l_newBufferedImage, new('JcEclipseImage', [send(sf('JcBareMain', 'shell'), jm_getDisplay, []), l_newWidth, l_newHeight])),
        local(l_gc, new('JcGC', [l_newBufferedImage])),
        local(l_affineTransform, new('JcTransform', [send(l_gc, jm_getDevice, [])])),
        do(send(l_affineTransform, jm_scale, [l_ratioX, l_ratioY])),
        do(send(l_affineTransform, jm_translate, [l_dx, l_dy])),
        do(send(l_gc, jm_setTransform, [l_affineTransform])),
        do(send(l_gc, jm_setAntialias, [sf('JcSWT', 'ON')])),
        do(send(l_gc, jm_setInterpolation, [sf('JcSWT', 'HIGH')])),
        do(send(l_gc, jm_drawImage, [l_bufferedImage, 0, 0, fld(send(l_bufferedImage, jm_getBounds, []), f_width), fld(send(l_bufferedImage, jm_getBounds, []), f_height), 0, 0, l_newWidth, l_newHeight])),
        do(send(l_gc, jm_dispose, [])),
        ret(l_newBufferedImage)]).

    
jmethod('JcImageUtil', i, jm_drawTransformedImage, [l_image, l_parent, l_dx, l_dy, l_width, l_height],
    [nop,
        local(l_imageCanvas, new('JcEclipseCanvas', [l_parent, sf('JcSWT', 'NONE')])),
        do(send(l_imageCanvas, jm_addPaintListener, [anon(1, 'JcAnon_org_allbinary_media_image_ImageUtil_1', 'JObject', [], [m(jm_paintControl, [l_event], [nop,
                local(l_gc, fld(l_event, f_gc)),
                local(l_affineTransform, new('JcTransform', [send(l_gc, jm_getDevice, [])])),
                do(send(l_affineTransform, jm_translate, [l_dx, l_dy])),
                do(send(l_gc, jm_setAntialias, [sf('JcSWT', 'ON')])),
                do(send(l_gc, jm_setInterpolation, [sf('JcSWT', 'HIGH')])),
                do(send(l_gc, jm_drawImage, [l_image, 0, 0, fld(send(l_image, jm_getBounds, []), f_width), fld(send(l_image, jm_getBounds, []), f_height), 0, 0, l_width, l_height]))])], [])])),
        ret(l_imageCanvas)]).

    
jmethod('JcImageUtil', i, jm_toString, [l_bufferedImage],
    [nop,
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_imageData, send(l_bufferedImage, jm_getImageData, [])),
        do(send(l_stringBuffer, jm_append, [" org.eclipse.swt.graphics.Image: "])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(l_imageData, f_width)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(l_imageData, f_height)])),
        do(send(l_stringBuffer, jm_append, [" Type: "])),
        do(send(l_stringBuffer, jm_appendint, [fld(l_imageData, f_type)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

jclass('JcAnon_org_allbinary_media_image_ImageUtil_1', 'JObject', ['JcPaintListener'], [jcap = []], [], 'org.allbinary.media.image', anonymous).

