% Generated Code Do Not Modify

jclass('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_image = null, f_angleIncrement = 0, f_animationBehaviorFactory = null], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [ret(alloc('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', jinit_JcAllBinaryFlickerAndroidImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory], false))]).

jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', i, jinit_JcAllBinaryFlickerAndroidImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_image), sf('JcNullImage', 'NULL_IMAGE')),
        do(send(this, jm_setImage, [l_image])),
        set(fld(this, f_angleIncrement), l_angleIncrement),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory)]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_image, send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImage, [send(this, jm_getImage, [])])),
        ret(new('JcAllBinaryFlickerAndroidImageRotationAnimation', [send(this, jm_getImage, []), l_image, scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', i, jm_getAngleIncrement, [],
    [nop,
        ret(fld(this, f_angleIncrement))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', i, jm_setImage, [l_image],
    [nop,
        set(fld(this, f_image), l_image)]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', i, jm_getImage, [],
    [nop,
        ret(fld(this, f_image))]).

    
jmethod('JcAllBinaryFlickerAndroidImageRotationAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

