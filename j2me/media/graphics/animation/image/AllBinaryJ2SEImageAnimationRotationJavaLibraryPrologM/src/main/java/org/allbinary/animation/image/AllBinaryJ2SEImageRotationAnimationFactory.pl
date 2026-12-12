% Generated Code Do Not Modify

jclass('JcAllBinaryJ2SEImageRotationAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_angleIncrementP = 0, f_resizeCanvasForRotation = false], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', s, jm_createDXY, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [nop,
        local(l_imageRotationAnimationFactory, new('JcAllBinaryJ2SEImageRotationAnimationFactory', [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation])),
        set(fld(fld(l_imageRotationAnimationFactory, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(l_imageRotationAnimationFactory, f_animationFactoryInitializationVisitor), f_dy), l_dy),
        set(fld(fld(l_imageRotationAnimationFactory, f_animationFactoryInitializationVisitor), f_originalDx), l_dx),
        set(fld(fld(l_imageRotationAnimationFactory, f_animationFactoryInitializationVisitor), f_originalDy), l_dy),
        ret(l_imageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [ret(alloc('JcAllBinaryJ2SEImageRotationAnimationFactory', jinit_JcAllBinaryJ2SEImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation], false))]).

jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', i, jinit_JcAllBinaryJ2SEImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory, l_resizeCanvasForRotation],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_angleIncrementP), l_angleIncrement),
        set(fld(this, f_resizeCanvasForRotation), l_resizeCanvasForRotation)]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', i, jm_getCanvasImage, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(and(fld(this, f_resizeCanvasForRotation), not(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL)]))), [
            ret(send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImageScale, [send(this, jm_getImage, []), 1.44, false]))], [
            ret(send(this, jm_getImage, []))])]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_imageCopyUtil, scall('JcImageCopyUtil', jm_getInstance, [])),
        local(l_canvasImage, send(this, jm_getCanvasImage, [])),
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [l_canvasImage, fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_openGLUtil, scall('JcOpenGLUtil', jm_getInstance, [])),
        set(l_scaledImage, send(l_openGLUtil, jm_addImage, [l_scaledImage])),
        local(l_copyOfScaledImage, send(l_imageCopyUtil, jm_createImageForRotation, [l_scaledImage])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAllBinaryAdjustedJ2SEImageRotationAnimation', [l_scaledImage, l_copyOfScaledImage, scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrementP)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcAllBinaryJ2SEImageRotationAnimation', [l_scaledImage, l_copyOfScaledImage, scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrementP)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcAllBinaryJ2SEImageRotationAnimationFactory', i, jm_getAngleIncrement, [],
    [nop,
        ret(fld(this, f_angleIncrementP))]).

