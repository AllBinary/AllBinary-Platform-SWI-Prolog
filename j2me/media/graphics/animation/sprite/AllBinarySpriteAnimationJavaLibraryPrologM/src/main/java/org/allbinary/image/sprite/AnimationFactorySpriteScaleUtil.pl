% Generated Code Do Not Modify

jclass('JcAnimationFactorySpriteScaleUtil', 'JObject', [], [f_imageCache = null, f_imageScaleUtil = null, f_openGLUtil = null, f_j2seMath = null, f_openGLESImageExclusionUtil = null], ['instance' = null], 'org.allbinary.image.sprite', class).

jmethod('JcAnimationFactorySpriteScaleUtil', s, jclinit, [],
    [nop,
        set(sf('JcAnimationFactorySpriteScaleUtil', 'instance'), new('JcAnimationFactorySpriteScaleUtil', []))]).

jmethod('JcAnimationFactorySpriteScaleUtil', s, jnew, [],
    [ret(alloc('JcAnimationFactorySpriteScaleUtil', jinit_JcAnimationFactorySpriteScaleUtil, [], false))]).

jmethod('JcAnimationFactorySpriteScaleUtil', i, jinit_JcAnimationFactorySpriteScaleUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageCache), scall('JcImageCacheFactory', jm_getInstance, [])),
        set(fld(this, f_imageScaleUtil), scall('JcImageScaleUtil', jm_getInstance, [])),
        set(fld(this, f_openGLUtil), scall('JcOpenGLUtil', jm_getInstance, [])),
        set(fld(this, f_j2seMath), scall('JcJ2SEMath', jm_getInstance, [])),
        set(fld(this, f_openGLESImageExclusionUtil), scall('JcOpenGLESImageExclusionUtil', jm_getInstance, []))]).

    
jmethod('JcAnimationFactorySpriteScaleUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnimationFactorySpriteScaleUtil', 'instance'))]).

    
jmethod('JcAnimationFactorySpriteScaleUtil', i, jm_createImage, [l_image, l_width, l_height, l_scaleWidth, l_scaleHeight],
    [nop,
        local(l_spriteFactory, scall('JcSpriteFactory', jm_getInstance, [])),
        local(l_sprite, null),
        local(l_scaledImage, null),
        if(and(ne(l_scaleWidth, 0), ne(l_scaleHeight, 0)), [
            local(l_scaleX, bin(d, div, conv(d, l_scaleWidth), conv(d, l_width))),
            local(l_scaleY, bin(d, div, conv(d, l_scaleHeight), conv(d, l_height))),
            if(or(and(eq(l_scaleX, 1.0), eq(l_scaleY, 1.0)), or(eq(l_scaleX, 0.0), eq(l_scaleY, 0.0))), [
                set(l_scaledImage, send(fld(this, f_openGLUtil), jm_addImage, [l_image])),
                set(l_sprite, send(l_spriteFactory, jm_createSprite, [l_scaledImage, l_width, l_height]))], [
                if(send(fld(this, f_openGLESImageExclusionUtil), jm_isCustomScaling, [l_image]), [
                    local(l_width2, send(fld(this, f_j2seMath), jm_round, [bin(d, sub, conv(d, l_scaleWidth), 0.5)])),
                    local(l_height2, send(fld(this, f_j2seMath), jm_round, [bin(d, sub, conv(d, l_scaleHeight), 0.5)])),
                    local(l_multiplesOf16Width, bin(i, div, l_width2, 16)),
                    local(l_by16Width, bin(i, mul, l_multiplesOf16Width, 16)),
                    set(l_scaleX, bin(d, div, conv(d, l_by16Width), conv(d, l_width))),
                    local(l_multiplesOf16Height, bin(i, div, l_height2, 16)),
                    local(l_by16Height, bin(i, mul, l_multiplesOf16Height, 16)),
                    set(l_scaleY, bin(d, div, conv(d, l_by16Height), conv(d, l_height))),
                    if(cmp(lt, l_scaleWidth, l_width), [
                        set(l_scaleX, bin(d, mul, l_scaleX, 2.35))], []),
                    if(cmp(lt, l_scaleHeight, l_height), [
                        set(l_scaleY, bin(d, mul, l_scaleY, 2.35))], [])], []),
                set(l_scaledImage, send(fld(this, f_imageScaleUtil), jm_createImage2, [fld(this, f_imageCache), l_image, l_scaleX, 1.0, l_scaleY, 1.0, true])),
                set(l_sprite, send(l_spriteFactory, jm_createSprite, [l_scaledImage, conv(i, bin(d, mul, conv(d, l_width), l_scaleX)), conv(i, bin(d, mul, conv(d, l_height), l_scaleY))]))])], [
            set(l_scaledImage, send(fld(this, f_openGLUtil), jm_addImage, [l_image])),
            set(l_sprite, send(l_spriteFactory, jm_createSprite, [l_scaledImage, l_width, l_height]))]),
        ret(l_sprite)]).

