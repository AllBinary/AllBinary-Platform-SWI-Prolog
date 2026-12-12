% Generated Code Do Not Modify

jclass('JcLeftToRightImageAnimationFactory', 'JcBaseImageAnimationFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcLeftToRightImageAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcLeftToRightImageAnimationFactory', s, jnew, [l_image, l_sequenceArray, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcLeftToRightImageAnimationFactory', jinit_JcLeftToRightImageAnimationFactory, [l_image, l_sequenceArray, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcLeftToRightImageAnimationFactory', i, jinit_JcLeftToRightImageAnimationFactory, [l_image, l_sequenceArray, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), l_dx, l_dy, l_animationBehaviorFactory]))]).

    
jmethod('JcLeftToRightImageAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAdjustedLeftToRightImageAnimation', [l_scaledImage, send(this, jm_getSequenceArray, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcLeftToRightImageAnimation', [l_scaledImage, send(this, jm_getSequenceArray, []), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

