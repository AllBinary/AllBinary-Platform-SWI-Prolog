% Generated Code Do Not Modify

jclass('JcAnimationFactoryImageScaleUtil', 'JObject', [], [f_imageScaleUtil = null], ['instance' = null], 'org.allbinary.image', class).

jmethod('JcAnimationFactoryImageScaleUtil', s, jclinit, [],
    [nop,
        set(sf('JcAnimationFactoryImageScaleUtil', 'instance'), new('JcAnimationFactoryImageScaleUtil', []))]).

jmethod('JcAnimationFactoryImageScaleUtil', s, jnew, [],
    [ret(alloc('JcAnimationFactoryImageScaleUtil', jinit_JcAnimationFactoryImageScaleUtil, [], false))]).

jmethod('JcAnimationFactoryImageScaleUtil', i, jinit_JcAnimationFactoryImageScaleUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageScaleUtil), scall('JcImageJ2MEScaleUtil', jm_getInstance, []))]).

    
jmethod('JcAnimationFactoryImageScaleUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnimationFactoryImageScaleUtil', 'instance'))]).

    
jmethod('JcAnimationFactoryImageScaleUtil', i, jm_createImage, [l_image, l_width, l_height, l_scaleWidth, l_scaleHeight],
    [nop,
        local(l_scaledImage, null),
        if(and(ne(l_scaleWidth, 0), ne(l_scaleHeight, 0)), [
            local(l_scaleX, bin(d, div, conv(d, l_scaleWidth), conv(d, l_width))),
            local(l_scaleY, bin(d, div, conv(d, l_scaleHeight), conv(d, l_height))),
            if(or(and(eq(l_scaleX, 1.0), eq(l_scaleY, 1.0)), or(eq(l_scaleX, 0.0), eq(l_scaleY, 0.0))), [
                set(l_scaledImage, l_image)], [
                local(l_scaledWidth, conv(i, bin(d, mul, l_scaleX, conv(d, l_width)))),
                local(l_scaledHeight, conv(i, bin(d, mul, l_scaleY, conv(d, l_height)))),
                set(l_scaledImage, send(fld(this, f_imageScaleUtil), jm_scale, [l_image, l_scaledWidth, l_scaledHeight]))])], [
            set(l_scaledImage, l_image)]),
        ret(l_scaledImage)]).

    
jmethod('JcAnimationFactoryImageScaleUtil', i, jm_processAdjust, [l_baseImageAnimationFactory],
    [nop,
        local(l_scaleProperties, send(l_baseImageAnimationFactory, jm_getScalePropertiesP, [])),
        if(and(ne(fld(l_scaleProperties, f_scaleWidth), 0), ne(fld(l_scaleProperties, f_scaleHeight), 0)), [
            local(l_animationFactoryInitializationVisitor, send(l_baseImageAnimationFactory, jm_getAnimationFactoryInitializationVisitorP, [])),
            local(l_scaleX, bin(d, div, conv(d, fld(l_scaleProperties, f_scaleWidth)), conv(d, fld(l_animationFactoryInitializationVisitor, f_width)))),
            local(l_scaleY, bin(d, div, conv(d, fld(l_scaleProperties, f_scaleHeight)), conv(d, fld(l_animationFactoryInitializationVisitor, f_height)))),
            if(or(and(eq(l_scaleX, 1.0), eq(l_scaleY, 1.0)), or(eq(l_scaleX, 0.0), eq(l_scaleY, 0.0))), [], [
                set(fld(l_animationFactoryInitializationVisitor, f_dx), conv(i, bin(d, mul, conv(d, fld(l_animationFactoryInitializationVisitor, f_originalDx)), l_scaleX))),
                set(fld(l_animationFactoryInitializationVisitor, f_dy), conv(i, bin(d, mul, conv(d, fld(l_animationFactoryInitializationVisitor, f_originalDy)), l_scaleY)))])], [])]).

