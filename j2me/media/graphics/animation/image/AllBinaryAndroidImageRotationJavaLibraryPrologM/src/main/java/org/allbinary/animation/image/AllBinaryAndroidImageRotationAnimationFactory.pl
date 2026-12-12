% Generated Code Do Not Modify

jclass('JcAllBinaryAndroidImageRotationAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_angleIncrement = 0, f_resizeCanvasForRotation = false], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jm_createFactory, [l_image, l_width, l_height, l_animationBehaviorFactory],
    [nop,
        ret(new('JcAllBinaryAndroidImageRotationAnimationFactory', [l_image, l_width, l_height, conv(s, bin(i, div, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, []))), l_animationBehaviorFactory, false]))]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jm_createFactoryA, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        ret(new('JcAllBinaryAndroidImageRotationAnimationFactory', [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, false]))]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jm_createFactoryU, [l_image, l_animationBehaviorFactory],
    [nop,
        local(l_androidImageRotationAnimationFactory, new('JcAllBinaryAndroidImageRotationAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), conv(s, bin(i, div, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, []))), l_animationBehaviorFactory, false])),
        do(send(l_androidImageRotationAnimationFactory, jm_init, [neg(i, bin(i, shr, send(l_image, jm_getWidth, []), 2)), neg(i, bin(i, shr, send(l_image, jm_getHeight, []), 2))])),
        ret(l_androidImageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jm_createFactoryDXYU, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_androidImageRotationAnimationFactory, new('JcAllBinaryAndroidImageRotationAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), conv(s, bin(i, div, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, []))), l_animationBehaviorFactory, false])),
        do(send(l_androidImageRotationAnimationFactory, jm_init, [l_dx, l_dy])),
        ret(l_androidImageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jm_createFactoryADXY, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [nop,
        local(l_androidImageRotationAnimationFactory, new('JcAllBinaryAndroidImageRotationAnimationFactory', [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation])),
        do(send(l_androidImageRotationAnimationFactory, jm_init, [l_dx, l_dy])),
        ret(l_androidImageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_originalDx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_originalDy), l_dy)]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [ret(alloc('JcAllBinaryAndroidImageRotationAnimationFactory', jinit_JcAllBinaryAndroidImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation], false))]).

jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', i, jinit_JcAllBinaryAndroidImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_angleIncrement), l_angleIncrement),
        set(fld(this, f_resizeCanvasForRotation), l_resizeCanvasForRotation)]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', i, jm_getCanvasImage, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(and(fld(this, f_resizeCanvasForRotation), not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]))), [
            ret(send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImageScale, [send(this, jm_getImage, []), 1.44, false]))], [
            ret(send(this, jm_getImage, []))])]).

    
jmethod('JcAllBinaryAndroidImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_canvasImage, send(this, jm_getCanvasImage, [])),
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [l_canvasImage, fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_copyOfScaledImage, send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImage, [l_scaledImage])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAllBinaryAdjustedAndroidImageRotationAnimation', [l_scaledImage, l_copyOfScaledImage, scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcAllBinaryFlickerAndroidImageRotationAnimation', [l_scaledImage, l_copyOfScaledImage, scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

