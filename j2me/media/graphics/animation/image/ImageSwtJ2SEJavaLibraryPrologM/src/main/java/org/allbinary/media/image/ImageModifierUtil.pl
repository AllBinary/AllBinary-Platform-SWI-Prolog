% Generated Code Do Not Modify

jclass('JcImageModifierUtil', 'JObject', [], [f_logUtil = null, f_imageCopyUtil = null, f_features = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageModifierUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageModifierUtil', 'instance'), new('JcImageModifierUtil', []))]).

jmethod('JcImageModifierUtil', s, jnew, [],
    [ret(alloc('JcImageModifierUtil', jinit_JcImageModifierUtil, [], false))]).

jmethod('JcImageModifierUtil', i, jinit_JcImageModifierUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_imageCopyUtil), scall('JcImageCopyUtil', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, []))]).

    
jmethod('JcImageModifierUtil', s, jm_getInstanceOrCreate, [],
    [nop,
        ret(sf('JcImageModifierUtil', 'instance'))]).

    
jmethod('JcImageModifierUtil', i, jm_setBasicColorP, [l_basicColor],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_setColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop,
        local(l_newBufferedImage, null),
        if(send(l_image, jm_isMutable, []), [
            local(l_swtImage, l_image),
            set(l_newBufferedImage, send(l_swtImage, jm_getImage, []))], [
            local(l_swtImage, l_image),
            set(l_newBufferedImage, send(l_swtImage, jm_getImage, []))]),
        local(l_r, fld(l_basicColor, f_red)),
        local(l_g, fld(l_basicColor, f_green)),
        local(l_b, fld(l_basicColor, f_blue)),
        local(l_width, send(l_image, jm_getWidth, [])),
        local(l_height, send(l_image, jm_getHeight, [])),
        local(l_imageData, send(l_newBufferedImage, jm_getImageData, [])),
        if(eq(fld(l_imageData, f_depth), 24), [
            local(l_rx, 0),
            local(l_gx, 0),
            local(l_bx, 0),
            local(l_index3, 0),
            for([local(l_index, 0)], cmp(lt, l_index, l_width), [do(pre(l_index, i, 1))], [
                for([local(l_index2, 0)], cmp(lt, l_index2, l_height), [do(pre(l_index2, i, 1))], [
                    set(l_index3, bin(i, add, bin(i, mul, l_index2, fld(l_imageData, f_bytesPerLine)), bin(i, mul, l_index, 4))),
                    set(l_rx, bin(i, shl, bin(i, and, idx(fld(l_imageData, f_data), l_index3), 0xFF), 16)),
                    set(l_gx, bin(i, shl, bin(i, and, idx(fld(l_imageData, f_data), bin(i, add, l_index3, 1)), 0xFF), 8)),
                    set(l_bx, bin(i, and, idx(fld(l_imageData, f_data), bin(i, add, l_index3, 2)), 0xFF)),
                    if(or(or(ne(l_rx, 0), ne(l_gx, 0)), ne(l_bx, 0)), [
                        set(idx(fld(l_imageData, f_data), l_index3), conv(b, l_r)),
                        set(idx(fld(l_imageData, f_data), bin(i, add, l_index3, 1)), conv(b, l_g)),
                        set(idx(fld(l_imageData, f_data), bin(i, add, l_index3, 2)), conv(b, l_b))], [])])])], [])]).

    
jmethod('JcImageModifierUtil', i, jm_changeColor, [l_unusedOriginalImage, l_image, l_imageIndex, l_basicColor],
    [nop,
        if(send(fld(this, f_features), jm_isFeature, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            if(cmp(ge, send(l_image, jm_getType, []), sf('JcOpenGLESImage', 'TYPE')), [
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [l_image])),
                set(fld(l_openGLESImage, f_imageProcessor), scall('JcModifierOpenGLESImageProcessor', jm_getInstance, [])),
                set(fld(fld(l_openGLESImage, f_openGLESImageProperties), f_redf), send(l_basicColor, jm_getRedComponent, [])),
                set(fld(fld(l_openGLESImage, f_openGLESImageProperties), f_greenf), send(l_basicColor, jm_getGreenComponent, [])),
                set(fld(fld(l_openGLESImage, f_openGLESImageProperties), f_bluef), send(l_basicColor, jm_getBlueComponent, [])),
                ret], [])], []),
        local(l_newBufferedImage, null),
        if(send(l_image, jm_isMutable, []), [
            local(l_swtImage, l_image),
            set(l_newBufferedImage, send(l_swtImage, jm_getImage, []))], [
            local(l_swtImage, l_image),
            set(l_newBufferedImage, send(l_swtImage, jm_getImage, []))]),
        local(l_MAX, 255.0),
        local(l_r, bin(d, div, conv(d, fld(l_basicColor, f_red)), l_MAX)),
        local(l_g, bin(d, div, conv(d, fld(l_basicColor, f_green)), l_MAX)),
        local(l_b, bin(d, div, conv(d, fld(l_basicColor, f_blue)), l_MAX)),
        local(l_rx, 0),
        local(l_gx, 0),
        local(l_bx, 0),
        local(l_imageData, send(l_newBufferedImage, jm_getImageData, [])),
        if(eq(fld(l_imageData, f_depth), 24), [
            local(l_size, alen(fld(l_imageData, f_data))),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [set(l_index, bin(i, add, l_index, 4))], [
                set(l_rx, bin(i, shl, bin(i, and, idx(fld(l_imageData, f_data), l_index), 0xFF), 16)),
                set(l_gx, bin(i, shl, bin(i, and, idx(fld(l_imageData, f_data), bin(i, add, l_index, 1)), 0xFF), 8)),
                set(l_bx, bin(i, and, idx(fld(l_imageData, f_data), bin(i, add, l_index, 2)), 0xFF)),
                set(l_rx, conv(i, bin(d, mul, l_rx, l_r))),
                set(l_gx, conv(i, bin(d, mul, l_gx, l_g))),
                set(l_bx, conv(i, bin(d, mul, l_bx, l_b))),
                set(idx(fld(l_imageData, f_data), l_index), conv(b, l_rx)),
                set(idx(fld(l_imageData, f_data), bin(i, add, l_index, 1)), conv(b, l_gx)),
                set(idx(fld(l_imageData, f_data), bin(i, add, l_index, 2)), conv(b, l_bx))])], [])]).

    
jmethod('JcImageModifierUtil', i, jm_setAlpha, [l_unusedOriginalImage, l_image, l_imageIndex, l_alphaInt],
    [nop,
        if(send(fld(this, f_features), jm_isFeature, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]), [
            if(cmp(ge, send(l_image, jm_getType, []), sf('JcOpenGLESImage', 'TYPE')), [
                local(l_openGLESImage, scall('JcSwtOpenGLESImageBridge', jm_getOpenGLESImage, [l_image])),
                set(fld(l_openGLESImage, f_imageProcessor), scall('JcModifierOpenGLESImageProcessor', jm_getInstance, [])),
                set(fld(fld(l_openGLESImage, f_openGLESImageProperties), f_alphaf), bin(d, div, conv(d, l_alphaInt), 255.0)),
                ret], [])], []),
        do(send(this, jm_setAlphaSWT, [l_image, l_alphaInt]))]).

    
jmethod('JcImageModifierUtil', i, jm_setAlphaSWT, [l_image, l_alphaInt],
    [nop,
        local(l_alpha, conv(b, l_alphaInt)),
        local(l_newBufferedImage, null),
        if(send(l_image, jm_isMutable, []), [
            local(l_swtImage, l_image),
            set(l_newBufferedImage, send(l_swtImage, jm_getImage, []))], [
            local(l_swtImage, l_image),
            set(l_newBufferedImage, send(l_swtImage, jm_getImage, []))]),
        set(fld(send(l_newBufferedImage, jm_getImageData, []), f_alpha), l_alpha)]).

    
jmethod('JcImageModifierUtil', i, jm_getImageArray, [l_originalImageArray],
    [nop,
        try([
            local(l_newImageArray, newarr([alen(l_originalImageArray)], null)),
            local(l_size, alen(l_newImageArray)),
            local(l_originalImage, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_originalImage, idx(l_originalImageArray, l_index)),
                local(l_image, send(fld(this, f_imageCopyUtil), jm_createImage, [l_originalImage])),
                set(idx(l_newImageArray, l_index), l_image)]),
            ret(l_newImageArray)], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_putOE, [fld(l_commonStrings, f_EXCEPTION), this, "getImageArray", l_e])),
            ret(l_originalImageArray)])], none)]).

    
jmethod('JcImageModifierUtil', i, jm_handleImage, [l_imageArray, l_index, l_image],
    [nop]).

    
jmethod('JcImageModifierUtil', i, jm_reset, [],
    [nop]).

