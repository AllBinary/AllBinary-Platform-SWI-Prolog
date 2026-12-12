% Generated Code Do Not Modify

jclass('JcAllBinaryHTMLImageRotationAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_angleIncrement = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', s, jm_createFactoryADXY, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        local(l_htmlImageRotationAnimationFactory, new('JcAllBinaryHTMLImageRotationAnimationFactory', [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory])),
        do(send(l_htmlImageRotationAnimationFactory, jm_init, [l_dx, l_dy])),
        ret(l_htmlImageRotationAnimationFactory)]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [ret(alloc('JcAllBinaryHTMLImageRotationAnimationFactory', jinit_JcAllBinaryHTMLImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory], false))]).

jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', i, jinit_JcAllBinaryHTMLImageRotationAnimationFactory, [l_image, l_width, l_height, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_angleIncrement), l_angleIncrement)]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_originalDx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_originalDy), l_dy)]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_copyOfScaledImage, send(scall('JcImageCopyUtil', jm_getInstance, []), jm_createImage, [l_scaledImage])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAllBinaryAdjustedHTMLImageRotationAnimation', [l_scaledImage, l_copyOfScaledImage, scall('JcAngleInfo', jm_getInstance, [send(this, jm_getAngleIncrement, [])]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcAllBinaryHTMLImageRotationAnimation', [l_scaledImage, l_copyOfScaledImage, scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcAllBinaryHTMLImageRotationAnimationFactory', i, jm_getAngleIncrement, [],
    [nop,
        ret(fld(this, f_angleIncrement))]).

