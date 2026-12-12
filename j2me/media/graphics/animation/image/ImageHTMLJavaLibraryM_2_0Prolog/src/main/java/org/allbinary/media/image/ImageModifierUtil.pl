% Generated Code Do Not Modify

jclass('JcImageModifierUtil', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_resourceCallbackStrings = null, f_playnUtil = null, f_alphaArray = null], [], 'org.allbinary.media.image', class).

jclass('JcImageModifierUtil_ImageCopyCallback', 'JObject', ['JcCallback'], [f_imageModifierUtil = null, f_imageArray = null, f_index = 0, f_image = null, f_image3 = null], [], 'org.allbinary.media.image', class).

jmethod('JcImageModifierUtil_ImageCopyCallback', s, jclinit, [],
    [nop]).

        
jmethod('JcImageModifierUtil_ImageCopyCallback', s, jnew, [l_imageModifierUtil, l_imageArray, l_index, l_image, l_image3],
    [ret(alloc('JcImageModifierUtil_ImageCopyCallback', jinit_JcImageModifierUtil_ImageCopyCallback, [l_imageModifierUtil, l_imageArray, l_index, l_image, l_image3], true))]).

jmethod('JcImageModifierUtil_ImageCopyCallback', i, jinit_JcImageModifierUtil_ImageCopyCallback, [l_imageModifierUtil, l_imageArray, l_index, l_image, l_image3],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
            set(fld(this, f_imageModifierUtil), l_imageModifierUtil),
            set(fld(this, f_imageArray), l_imageArray),
            set(fld(this, f_index), l_index),
            set(fld(this, f_image), l_image),
            set(fld(this, f_image3), l_image3)]).

        
jmethod('JcImageModifierUtil_ImageCopyCallback', i, jm_onSuccess, [l_resource],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_resourceCallbackStrings, fld(fld(this, f_imageModifierUtil), f_resourceCallbackStrings)),
            do(send(l_logUtil, jm_putF, [cat(str(fld(l_resourceCallbackStrings, f_DONE)), str(send(fld(this, f_image), jm_getName, []))), this, fld(l_resourceCallbackStrings, f_HANDLE_IMAGE)])),
            do(send(fld(this, f_imageModifierUtil), jm_copy, [fld(this, f_imageArray), fld(this, f_index), fld(this, f_image), fld(this, f_image3)]))]).

        
jmethod('JcImageModifierUtil_ImageCopyCallback', i, jm_onFailure, [l_e],
    [nop,
            local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
            local(l_resourceCallbackStrings, fld(fld(this, f_imageModifierUtil), f_resourceCallbackStrings)),
            do(send(l_logUtil, jm_put, [send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(fld(this, f_imageModifierUtil), f_commonStrings), f_EXCEPTION_LABEL)]), jm_append, [fld(l_resourceCallbackStrings, f_ERROR)]), jm_append, [send(fld(this, f_image), jm_getName, [])]), jm_toString, []), this, fld(l_resourceCallbackStrings, f_HANDLE_IMAGE), l_e]))]).

jmethod('JcImageModifierUtil', s, jclinit, [],
    [nop]).

jmethod('JcImageModifierUtil', s, jnew, [],
    [ret(alloc('JcImageModifierUtil', jinit_JcImageModifierUtil, [], false))]).

jmethod('JcImageModifierUtil', i, jinit_JcImageModifierUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_resourceCallbackStrings), scall('JcResourceCallbackStrings', jm_getInstance, [])),
        set(fld(this, f_playnUtil), scall('JcHTMLPlaynUtil', jm_getInstance, []))]).

    
jmethod('JcImageModifierUtil', s, jm_getInstanceOrCreate, [],
    [nop,
        ret(new('JcImageModifierUtil', []))]).

    
jmethod('JcImageModifierUtil', i, jm_setColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_changeColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha, [l_originalImage, l_image, l_imageIndex, l_alpha],
    [nop,
        local(l_alphaF, conv(d, l_alpha)),
        local(l_alphaFloat, bin(d, div, l_alphaF, 255.0)),
        do(send(this, jm_setAlphaF, [l_originalImage, l_image, l_imageIndex, l_alphaFloat]))]).

    
jmethod('JcImageModifierUtil', i, jm_setAlphaF, [l_originalImage, l_image, l_imageIndex, l_alpha],
    [nop,
        if(idx(fld(this, f_alphaArray), l_imageIndex), [
            set(idx(fld(this, f_alphaArray), l_imageIndex), false),
            do(send(this, jm_setAlpha2, [l_originalImage, l_image, l_imageIndex, l_alpha]))], [])]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha2, [l_originalImage, l_image, l_imageIndex, l_alpha],
    [nop,
        local(l_htmlImage, l_image),
        local(l_canvasImage, send(l_htmlImage, jm_getImage, [])),
        local(l_originalPlaynImage, send(l_originalImage, jm_getImage, [])),
        local(l_canvas, send(fld(this, f_playnUtil), jm_getCanvas, [l_canvasImage])),
        do(send(l_canvas, jm_clear, [])),
        do(send(l_canvas, jm_setAlpha, [l_alpha])),
        do(send(l_canvas, jm_draw, [l_originalPlaynImage, 0, 0]))]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha3, [l_image, l_alpha],
    [nop,
        local(l_alphaF, l_alpha),
        local(l_alphaFloat, bin(d, div, l_alphaF, 255.0)),
        local(l_htmlImage, l_image),
        local(l_canvasImage, send(l_htmlImage, jm_getImage, [])),
        local(l_canvas, send(fld(this, f_playnUtil), jm_getCanvas, [l_canvasImage])),
        do(send(l_canvas, jm_setAlpha, [l_alphaFloat]))]).

    
jmethod('JcImageModifierUtil', i, jm_getImageArray, [l_originalImageArray],
    [nop,
        local(l_size, alen(l_originalImageArray)),
        set(fld(this, f_alphaArray), newarr([l_size], false)),
        local(l_imageArray, newarr([l_size], null)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(l_imageArray, l_index), idx(l_originalImageArray, l_index)),
            do(send(this, jm_handleImage, [l_imageArray, l_index, idx(l_originalImageArray, l_index)]))]),
        ret(l_imageArray)]).

    
jmethod('JcImageModifierUtil', i, jm_handleImage, [l_imageArray, l_index, l_image],
    [nop,
        local(l_image3, send(l_image, jm_getImage, [])),
        if(ne(l_image3, null), [
            if(or(or(send(l_image3, jm_isReady, []), cmp(le, bin(i, add, send(l_image3, jm_width, []), send(l_image3, jm_height, [])), 0)), eq(send(l_image, jm_getName, []), fld(fld(this, f_resourceCallbackStrings), f_FROM_DATA))), [
                do(send(this, jm_copy, [l_imageArray, l_index, l_image, l_image3]))], [
                local(l_callback, newouter(this, 'JcImageModifierUtil_ImageCopyCallback', [this, l_imageArray, l_index, l_image, l_image3])),
                do(send(l_image3, jm_addCallback, [l_callback]))])], [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(fld(this, f_resourceCallbackStrings), f_NULL)), str(send(l_image, jm_isMutable, []))), this, fld(fld(this, f_resourceCallbackStrings), f_HANDLE_IMAGE)]))])]).

    
jmethod('JcImageModifierUtil', i, jm_copy, [l_imageArray, l_index, l_image, l_image3],
    [nop,
        try([
            local(l_image2, scall('JcImage', jm_createImageWH, [conv(i, send(l_image3, jm_width, [])), conv(i, send(l_image3, jm_height, []))])),
            local(l_graphics, send(l_image2, jm_getGraphics, [])),
            do(send(l_graphics, jm_drawImage, [l_image, 0, 0, sf('JcAnchor', 'TOP_LEFT')])),
            set(idx(l_imageArray, l_index), l_image2)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)), str(fld(fld(this, f_resourceCallbackStrings), f_DONE))), this, fld(fld(this, f_resourceCallbackStrings), f_HANDLE_IMAGE)]))])], none)]).

    
jmethod('JcImageModifierUtil', i, jm_reset, [],
    [nop,
        local(l_size, alen(fld(this, f_alphaArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_alphaArray), l_index), true)])]).

