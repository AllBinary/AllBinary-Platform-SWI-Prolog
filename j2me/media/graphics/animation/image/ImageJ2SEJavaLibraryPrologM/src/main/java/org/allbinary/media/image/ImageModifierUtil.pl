% Generated Code Do Not Modify

jclass('JcImageModifierUtil', 'JObject', [], [f_imageUtil = null, f_colorArray = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageModifierUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageModifierUtil', 'instance'), new('JcImageModifierUtil', []))]).

jmethod('JcImageModifierUtil', s, jnew, [],
    [ret(alloc('JcImageModifierUtil', jinit_JcImageModifierUtil, [], false))]).

jmethod('JcImageModifierUtil', i, jinit_JcImageModifierUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageUtil), scall('JcImageUtil', jm_getInstance, [])),
        set(fld(this, f_colorArray), newarr([1], 0))]).

    
jmethod('JcImageModifierUtil', s, jm_getInstanceOrCreate, [],
    [nop,
        ret(sf('JcImageModifierUtil', 'instance'))]).

    
jmethod('JcImageModifierUtil', i, jm_setBasicColorP, [l_basicColor],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_setColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop,
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_getBufferedImage, [l_image])),
        local(l_r, fld(l_basicColor, f_red)),
        local(l_g, fld(l_basicColor, f_green)),
        local(l_b, fld(l_basicColor, f_blue)),
        local(l_width, send(l_image, jm_getWidth, [])),
        local(l_height, send(l_image, jm_getHeight, [])),
        local(l_colorModel, null),
        local(l_dataElements, null),
        local(l_ax, 0),
        local(l_rx, 0),
        local(l_gx, 0),
        local(l_bx, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_width), [do(pre(l_index, i, 1))], [
            for([local(l_index2, 0)], cmp(lt, l_index2, l_height), [do(pre(l_index2, i, 1))], [
                set(l_colorModel, send(l_newBufferedImage, jm_getColorModel, [])),
                set(l_dataElements, send(send(l_newBufferedImage, jm_getRaster, []), jm_getDataElements, [l_index, l_index2, null])),
                set(l_ax, send(l_colorModel, jm_getAlpha, [l_dataElements])),
                set(l_rx, send(l_colorModel, jm_getRed, [l_dataElements])),
                set(l_gx, send(l_colorModel, jm_getGreen, [l_dataElements])),
                set(l_bx, send(l_colorModel, jm_getBlue, [l_dataElements])),
                if(or(or(ne(l_rx, 0), ne(l_gx, 0)), ne(l_bx, 0)), [
                    do(send(l_newBufferedImage, jm_setRGB, [l_index, l_index2, bin(i, or, bin(i, or, bin(i, or, bin(i, shl, l_ax, 24), bin(i, shl, l_r, 16)), bin(i, shl, l_g, 8)), conv(i, l_b))]))], [])])])]).

    
jmethod('JcImageModifierUtil', i, jm_changeColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop,
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_getBufferedImage, [l_image])),
        local(l_MAX, 255.0),
        local(l_r, bin(d, div, conv(d, fld(l_basicColor, f_red)), l_MAX)),
        local(l_g, bin(d, div, conv(d, fld(l_basicColor, f_green)), l_MAX)),
        local(l_b, bin(d, div, conv(d, fld(l_basicColor, f_blue)), l_MAX)),
        local(l_width, send(l_image, jm_getWidth, [])),
        local(l_height, send(l_image, jm_getHeight, [])),
        local(l_colorModel, null),
        local(l_dataElements, null),
        local(l_ax, 0),
        local(l_rx, 0),
        local(l_gx, 0),
        local(l_bx, 0),
        for([local(l_index, 0)], cmp(lt, l_index, l_width), [do(pre(l_index, i, 1))], [
            for([local(l_index2, 0)], cmp(lt, l_index2, l_height), [do(pre(l_index2, i, 1))], [
                set(l_colorModel, send(l_newBufferedImage, jm_getColorModel, [])),
                set(l_dataElements, send(send(l_newBufferedImage, jm_getRaster, []), jm_getDataElements, [l_index, l_index2, null])),
                set(l_ax, send(l_colorModel, jm_getAlpha, [l_dataElements])),
                set(l_rx, send(l_colorModel, jm_getRed, [l_dataElements])),
                set(l_gx, send(l_colorModel, jm_getGreen, [l_dataElements])),
                set(l_bx, send(l_colorModel, jm_getBlue, [l_dataElements])),
                set(l_rx, conv(i, bin(d, mul, l_rx, l_r))),
                set(l_gx, conv(i, bin(d, mul, l_gx, l_g))),
                set(l_bx, conv(i, bin(d, mul, l_bx, l_b))),
                do(send(l_newBufferedImage, jm_setRGB, [l_index, l_index2, bin(i, or, bin(i, or, bin(i, or, bin(i, shl, l_ax, 24), bin(i, shl, l_rx, 16)), bin(i, shl, l_gx, 8)), l_bx)]))])])]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha, [l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt],
    [nop,
        local(l_alpha, conv(b, l_alphaInt)),
        local(l_newBufferedImage, send(fld(this, f_imageUtil), jm_getBufferedImage, [l_image])),
        local(l_width, send(l_image, jm_getWidth, [])),
        local(l_height, send(l_image, jm_getHeight, [])),
        local(l_raster, send(l_newBufferedImage, jm_getAlphaRaster, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_width), [do(pre(l_index, i, 1))], [
            for([local(l_index2, 0)], cmp(lt, l_index2, l_height), [do(pre(l_index2, i, 1))], [
                do(send(l_raster, jm_getPixel, [l_index, l_index2, fld(this, f_colorArray)])),
                set(idx(fld(this, f_colorArray), 0), bin(i, and, conv(i, l_alpha), idx(fld(this, f_colorArray), 0))),
                do(send(l_raster, jm_setPixel, [l_index, l_index2, fld(this, f_colorArray)]))])])]).

    
jmethod('JcImageModifierUtil', i, jm_getImageArray, [l_originalImageArray],
    [nop,
        try([
            local(l_newImageArray, newarr([alen(l_originalImageArray)], null)),
            local(l_size, alen(l_newImageArray)),
            local(l_originalImage, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_originalImage, idx(l_originalImageArray, l_index)),
                local(l_image, send(scall('JcImageCreationUtil', jm_getInstance, []), jm_createImageWH, [send(l_originalImage, jm_getWidth, []), send(l_originalImage, jm_getHeight, [])])),
                do(send(send(l_image, jm_getGraphics, []), jm_drawImage, [l_originalImage, 0, 0, sf('JcAnchor', 'TOP_LEFT')])),
                set(idx(l_newImageArray, l_index), l_image)]),
            ret(l_newImageArray)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, "getImageArray", l_e])),
            ret(l_originalImageArray)])], none)]).

    
jmethod('JcImageModifierUtil', i, jm_handleImage, [l_imageArray, l_index, l_image],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_reset, [],
    [nop]).

