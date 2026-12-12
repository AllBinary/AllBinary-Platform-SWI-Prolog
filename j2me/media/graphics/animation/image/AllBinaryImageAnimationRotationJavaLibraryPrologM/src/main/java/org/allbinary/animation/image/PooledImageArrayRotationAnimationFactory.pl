% Generated Code Do Not Modify

jclass('JcPooledImageArrayRotationAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_allBinaryImageRotationAnimationInfo = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation.image', class).

jmethod('JcPooledImageArrayRotationAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcPooledImageArrayRotationAnimationFactory', s, jm_createFactory, [l_image, l_animationBehaviorFactory],
    [nop,
        local(l_totalAngle, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))),
        local(l_angleIncrement, bin(i, div, l_totalAngle, send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, []))),
        ret(new('JcPooledImageArrayRotationAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), neg(i, bin(i, shr, send(l_image, jm_getWidth, []), 2)), neg(i, bin(i, shr, send(l_image, jm_getHeight, []), 2)), l_angleIncrement, l_animationBehaviorFactory]))]).

    
jmethod('JcPooledImageArrayRotationAnimationFactory', s, jm_createDXY, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_totalAngle, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))),
        local(l_angleIncrement, bin(i, div, l_totalAngle, send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, []))),
        ret(new('JcPooledImageArrayRotationAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory]))]).

    
jmethod('JcPooledImageArrayRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory],
    [ret(alloc('JcPooledImageArrayRotationAnimationFactory', jinit_JcPooledImageArrayRotationAnimationFactory, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory], false))]).

jmethod('JcPooledImageArrayRotationAnimationFactory', i, jinit_JcPooledImageArrayRotationAnimationFactory, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_allBinaryImageRotationAnimationInfo), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory),
        local(l_totalAngle, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE))),
        local(l_imageArray, send(scall('JcImageToRotationImageArrayUtil', jm_getInstance, []), jm_generate, [l_image, l_angleIncrement, l_totalAngle])),
        set(fld(this, f_allBinaryImageRotationAnimationInfo), new('JcImageArrayRotationAnimationInfo', [l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy]))]).

    
jmethod('JcPooledImageArrayRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(scall('JcAdjustedImageArrayRotationAnimation', jm_createAdjustedImageArrayRotationAnimationInfo, [fld(this, f_allBinaryImageRotationAnimationInfo), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcPooledImageArrayRotationAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

