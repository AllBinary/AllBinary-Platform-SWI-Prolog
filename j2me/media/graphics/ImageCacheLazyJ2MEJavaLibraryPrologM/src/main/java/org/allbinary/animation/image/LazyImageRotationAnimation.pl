% Generated Code Do Not Modify

jclass('JcLazyImageRotationAnimation', 'JcRotationAnimation', [], [f_logUtil_LazyImageRotationAnimation = null, f_layoutIndex = 0, f_instanceId = 0, f_animationInterfaceFactoryInterface = null, f_NULL_INDEX_ANIMATION = null, f_animation = null, f_scaleProperties = null], ['SET_REAL_ANIMATION' = null], 'org.allbinary.animation.image', class).

jclass('JcLazyImageRotationAnimation_ActualRotationAnimation', 'JcRotationAnimation', [], [f_lazyImageRotationAnimation = null, f_index = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

            
jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', s, jnew, [l_lazyImageRotationAnimation],
    [ret(alloc('JcLazyImageRotationAnimation_ActualRotationAnimation', jinit_JcLazyImageRotationAnimation_ActualRotationAnimation, [l_lazyImageRotationAnimation], true))]).

jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', i, jinit_JcLazyImageRotationAnimation_ActualRotationAnimation, [l_lazyImageRotationAnimation],
    [nop,
                do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [scall('JcAngleInfo', jm_getInstance, [fld(scall('JcAngleFactory', jm_getInstance, []), f_QUARTER_TOTAL_ANGLE)]), scall('JcCircularIndexUtil', jm_createInstance, [4]), lex(f_animationBehavior)])),
                set(fld(this, f_lazyImageRotationAnimation), l_lazyImageRotationAnimation)]).

            
jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
                set(fld(this, f_index), l_index)]).

            
jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', i, jm_getFrame, [],
    [nop,
                ret(fld(this, f_index))]).

            
jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
                try([
                    do(send(scall('JcImageCacheFactory', jm_getInstance, []), jm_insertFirst, [enc('JcLazyImageRotationAnimation')])),
                    set(fld(fld(this, f_lazyImageRotationAnimation), f_animation), fld(fld(this, f_lazyImageRotationAnimation), f_NULL_INDEX_ANIMATION))], [c(['JcException'], l_e, [
                    local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

            
jmethod('JcLazyImageRotationAnimation_ActualRotationAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
                try([
                    do(send(scall('JcImageCacheFactory', jm_getInstance, []), jm_insertFirst, [enc('JcLazyImageRotationAnimation')])),
                    set(fld(fld(this, f_lazyImageRotationAnimation), f_animation), fld(fld(this, f_lazyImageRotationAnimation), f_NULL_INDEX_ANIMATION))], [c(['JcException'], l_e, [
                    local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
                    do(send(l_logUtil, jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

jmethod('JcLazyImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, [])),
        set(sf('JcLazyImageRotationAnimation', 'SET_REAL_ANIMATION'), "setRealAnimation")]).

    
jmethod('JcLazyImageRotationAnimation', s, jnew, [l_layoutIndex, l_instanceId, l_scaleProperties, l_animationInterfaceFactoryInterface, l_animationBehavior],
    [ret(alloc('JcLazyImageRotationAnimation', jinit_JcLazyImageRotationAnimation, [l_layoutIndex, l_instanceId, l_scaleProperties, l_animationInterfaceFactoryInterface, l_animationBehavior], false))]).

jmethod('JcLazyImageRotationAnimation', i, jinit_JcLazyImageRotationAnimation, [l_layoutIndex, l_instanceId, l_scaleProperties, l_animationInterfaceFactoryInterface, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [scall('JcAngleInfo', jm_getInstance, [fld(scall('JcAngleFactory', jm_getInstance, []), f_QUARTER_TOTAL_ANGLE)]), scall('JcCircularIndexUtil', jm_createInstance, [4]), l_animationBehavior])),
        set(fld(this, f_logUtil_LazyImageRotationAnimation), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_scaleProperties), sf('JcScaleProperties', 'instance')),
        set(fld(this, f_layoutIndex), l_layoutIndex),
        set(fld(this, f_instanceId), l_instanceId),
        set(fld(this, f_animationInterfaceFactoryInterface), l_animationInterfaceFactoryInterface),
        local(l_imageCache, scall('JcImageCacheFactory', jm_getInstance, [])),
        do(send(l_imageCache, jm_add, [this])),
        set(fld(this, f_scaleProperties), l_scaleProperties),
        set(fld(this, f_NULL_INDEX_ANIMATION), send(scall('JcNullRotationAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        nop,
        set(fld(this, f_animation), newouter(this, 'JcLazyImageRotationAnimation_ActualRotationAnimation', [this]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setRealAnimation, [],
    [nop,
        try([
            local(l_animation, fld(this, f_animation)),
            do(send(fld(this, f_animationInterfaceFactoryInterface), jm_setInitialScale, [fld(this, f_scaleProperties)])),
            set(fld(this, f_animation), send(fld(this, f_animationInterfaceFactoryInterface), jm_getInstance, [fld(this, f_instanceId)])),
            do(send(fld(this, f_animation), jm_setState, [l_animation]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_LazyImageRotationAnimation), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, sf('JcLazyImageRotationAnimation', 'SET_REAL_ANIMATION'), l_e]))])], none)]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setScale, [l_scaleX, l_scaleY],
    [nop,
        do(send(fld(this, f_animation), jm_setScale, [l_scaleX, l_scaleY]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getAnimationBehavior, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getAnimationBehavior, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_set, [l_gl],
    [nop,
        do(send(fld(this, f_animation), jm_set, [l_gl]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        do(send(fld(this, f_animation), jm_setAlpha, [l_alpha]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setDx, [l_dx],
    [nop,
        do(send(fld(this, f_animation), jm_setDx, [l_dx]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setDy, [l_dy],
    [nop,
        do(send(fld(this, f_animation), jm_setDy, [l_dy]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setMaxScale, [l_maxScaleX, l_maxScaleY],
    [nop,
        do(send(fld(this, f_animation), jm_setMaxScale, [l_maxScaleX, l_maxScaleY]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_nextRotation, [],
    [nop,
        local(l_rotationAnimation, fld(this, f_animation)),
        do(send(l_rotationAnimation, jm_nextRotation, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_previousRotation, [],
    [nop,
        local(l_rotationAnimation, fld(this, f_animation)),
        do(send(l_rotationAnimation, jm_previousRotation, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_nextRotationX, [],
    [nop,
        local(l_rotationAnimation, fld(this, f_animation)),
        do(send(l_rotationAnimation, jm_nextRotationX, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_previousRotationX, [],
    [nop,
        local(l_rotationAnimation, fld(this, f_animation)),
        do(send(l_rotationAnimation, jm_previousRotationX, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_nextRotationZ, [],
    [nop,
        local(l_rotationAnimation, fld(this, f_animation)),
        do(send(l_rotationAnimation, jm_nextRotationZ, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_previousRotationZ, [],
    [nop,
        local(l_rotationAnimation, fld(this, f_animation)),
        do(send(l_rotationAnimation, jm_previousRotationZ, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        do(send(fld(this, f_animation), jm_changeBasicColor, [l_basicColor]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getBasicColorP, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getChangeBasicColor, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getChangeBasicColor, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getChangeColor, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getChangeColor, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getColor, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getColor, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getDx, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getDx, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getDy, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getDy, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_isThreed, [],
    [nop,
        ret(send(fld(this, f_animation), jm_isThreed, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_animation), jm_nextFrame, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_reset, [],
    [nop,
        do(send(fld(this, f_animation), jm_reset, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_animation), jm_setFrame, [l_index]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getFrame, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getAnimationSize, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getSize, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_animation), jm_previousFrame, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_isLastFrame, [],
    [nop,
        ret(send(fld(this, f_animation), jm_isLastFrame, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_setSequence, [l_sequence],
    [nop,
        do(send(fld(this, f_animation), jm_setSequence, [l_sequence]))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getSequence, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getSequence, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_getWidth, [],
    [nop,
        ret(send(fld(this, f_animation), jm_getWidth, []))]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        try([
            do(send(fld(this, f_animation), jm_paintXY, [l_graphics, l_x, l_y]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_LazyImageRotationAnimation), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        try([
            do(send(fld(this, f_animation), jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil_LazyImageRotationAnimation), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

    
jmethod('JcLazyImageRotationAnimation', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_image, send(fld(this, f_animationInterfaceFactoryInterface), jm_getImage, [])),
        ret(send(send(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [sup(this, 'JcRotationAnimation', jm_toString, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_append, [send(l_image, jm_getName, [])]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_appendint, [conv(i, send(l_image, jm_getWidth, []))]), jm_append, [fld(l_commonSeps, f_SPACE)]), jm_appendint, [send(l_image, jm_getHeight, [])]), jm_toString, []))]).

