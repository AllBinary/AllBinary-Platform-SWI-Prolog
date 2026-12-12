% Generated Code Do Not Modify

jclass('JcRightToLeftImageAnimationFactory', 'JcBaseImageAnimationFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcRightToLeftImageAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcRightToLeftImageAnimationFactory', s, jnew, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcRightToLeftImageAnimationFactory', jinit_JcRightToLeftImageAnimationFactory, [l_image, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcRightToLeftImageAnimationFactory', i, jinit_JcRightToLeftImageAnimationFactory, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), l_dx, l_dy, l_animationBehaviorFactory]))]).

    
jmethod('JcRightToLeftImageAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAdjustedRightToLeftImageAnimation', [l_scaledImage, fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcRightToLeftImageAnimation', [l_scaledImage, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

