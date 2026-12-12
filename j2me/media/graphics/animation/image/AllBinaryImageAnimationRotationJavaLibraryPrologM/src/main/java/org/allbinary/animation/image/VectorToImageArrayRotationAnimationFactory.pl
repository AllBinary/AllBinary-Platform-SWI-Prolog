% Generated Code Do Not Modify

jclass('JcVectorToImageArrayRotationAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_imageArray = null, f_angleIncrement = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcVectorToImageArrayRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcVectorToImageArrayRotationAnimationFactory', s, jnew, [l_vectorInfo, l_basicColor, l_animationBehaviorFactory],
    [ret(alloc('JcVectorToImageArrayRotationAnimationFactory', jinit_JcVectorToImageArrayRotationAnimationFactory, [l_vectorInfo, l_basicColor, l_animationBehaviorFactory], false))]).

jmethod('JcVectorToImageArrayRotationAnimationFactory', i, jinit_JcVectorToImageArrayRotationAnimationFactory, [l_vectorInfo, l_basicColor, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [send(scall('JcAnimationFrameToImageUtil', jm_getInstance, []), jm_getInstanceTranslate, [send(l_vectorInfo, jm_getWidth, []), send(l_vectorInfo, jm_getHeight, []), scall('JcVectorAnimation', jm_createVectorAnimation, [send(l_vectorInfo, jm_getPoints, []), l_basicColor, send(l_animationBehaviorFactory, jm_getOrCreateInstance, [])])]), scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), 0, 0, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_imageArray), sf('JcNullImage', 'NULL_IMAGE_ARRAY')),
        do(send(this, jm_init, []))]).

    
jmethod('JcVectorToImageArrayRotationAnimationFactory', i, jm_init, [],
    [nop,
        local(l_angleFactory, scall('JcAngleFactory', jm_getInstance, [])),
        set(fld(this, f_angleIncrement), bin(i, div, conv(i, fld(l_angleFactory, f_TOTAL_ANGLE)), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, []))),
        set(fld(this, f_imageArray), send(scall('JcImageToRotationImageArrayUtil', jm_getInstance, []), jm_generate, [send(this, jm_getImage, []), send(this, jm_getAngleIncrement, []), conv(i, fld(l_angleFactory, f_TOTAL_ANGLE))]))]).

    
jmethod('JcVectorToImageArrayRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            ret(new('JcAdjustedImageArrayRotationAnimation', [fld(this, f_imageArray), scall('JcAngleInfo', jm_getInstance, [conv(s, send(this, jm_getAngleIncrement, []))]), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(scall('JcAdjustedImageArrayRotationAnimation', jm_createAnimation, [fld(this, f_imageArray), scall('JcAngleInfo', jm_getInstance, [conv(s, fld(this, f_angleIncrement))]), conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcVectorToImageArrayRotationAnimationFactory', i, jm_getAngleIncrement, [],
    [nop,
        ret(fld(this, f_angleIncrement))]).

    
jmethod('JcVectorToImageArrayRotationAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop,
        if(any([and(ne(l_scaleProperties, null), not(inst(l_scaleProperties, 'JcScaleProperties')))]), [ret(sup(this, 'JcBaseImageAnimationFactory', jm_setInitialScale, [l_scaleProperties]))], [])]).

