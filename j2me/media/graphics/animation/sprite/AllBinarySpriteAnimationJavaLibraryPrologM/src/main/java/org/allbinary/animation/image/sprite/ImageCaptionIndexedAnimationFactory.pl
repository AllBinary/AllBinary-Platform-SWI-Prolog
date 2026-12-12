% Generated Code Do Not Modify

jclass('JcImageCaptionIndexedAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_animationFactoryImageScaleUtil = null, f_animationFactorySpriteScaleUtil = null, f_captionImage = null, f_spriteMovieImage = null, f_frameWidth = 0, f_frameHeight = 0, f_captionDx = 0, f_captionDy = 0, f_dx = 0, f_dy = 0, f_time = 0, f_soundInterface = null, f_scaleProperties = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcImageCaptionIndexedAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcImageCaptionIndexedAnimationFactory', s, jnew, [l_captionImage, l_spriteMovieImage, l_soundInterface, l_frameWidth, l_frameHeight, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehaviorFactory],
    [ret(alloc('JcImageCaptionIndexedAnimationFactory', jinit_JcImageCaptionIndexedAnimationFactory, [l_captionImage, l_spriteMovieImage, l_soundInterface, l_frameWidth, l_frameHeight, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehaviorFactory], false))]).

jmethod('JcImageCaptionIndexedAnimationFactory', i, jinit_JcImageCaptionIndexedAnimationFactory, [l_captionImage, l_spriteMovieImage, l_soundInterface, l_frameWidth, l_frameHeight, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_animationFactoryImageScaleUtil), scall('JcAnimationFactoryImageScaleUtil', jm_getInstance, [])),
        set(fld(this, f_animationFactorySpriteScaleUtil), scall('JcAnimationFactorySpriteScaleUtil', jm_getInstance, [])),
        set(fld(this, f_scaleProperties), sf('JcScaleProperties', 'instance')),
        if(eq(l_animationBehaviorFactory, scall('JcAnimationBehaviorFactory', jm_getInstance, [])), [
            do(scall('JcForcedLogUtil', jm_log, ["Using default AnimationBehaviorFactory with IndexedAnimationFactory", this]))], []),
        set(fld(this, f_captionImage), l_captionImage),
        set(fld(this, f_spriteMovieImage), l_spriteMovieImage),
        set(fld(this, f_frameWidth), l_frameWidth),
        set(fld(this, f_frameHeight), l_frameHeight),
        set(fld(this, f_captionDx), l_captionDx),
        set(fld(this, f_captionDy), l_captionDy),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy),
        set(fld(this, f_time), l_time),
        set(fld(this, f_soundInterface), l_soundInterface),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory)]).

    
jmethod('JcImageCaptionIndexedAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [fld(this, f_captionImage), send(fld(this, f_captionImage), jm_getWidth, []), send(fld(this, f_captionImage), jm_getHeight, []), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_animationInterface, new('JcImageAnimation', [l_scaledImage, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])])),
        local(l_sprite, send(fld(this, f_animationFactorySpriteScaleUtil), jm_createImage, [fld(this, f_spriteMovieImage), fld(this, f_frameWidth), fld(this, f_frameHeight), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_movieIndexedAnimationInterface, new('JcSpriteIndexedAnimation', [l_sprite, fld(this, f_spriteMovieImage), fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ZERO_ARRAY), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])])),
        local(l_player, send(fld(this, f_soundInterface), jm_getPlayerP, [])),
        if(eq(l_player, null), [
            throw(new('JcException', ["Sound Was not Initialized"]))], []),
        ret(new('JcCaptionIndexedAnimation', [l_animationInterface, l_movieIndexedAnimationInterface, l_player, fld(this, f_captionDx), fld(this, f_captionDy), fld(this, f_dx), fld(this, f_dy), fld(this, f_time), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcImageCaptionIndexedAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop,
        set(fld(this, f_scaleProperties), l_scaleProperties)]).

