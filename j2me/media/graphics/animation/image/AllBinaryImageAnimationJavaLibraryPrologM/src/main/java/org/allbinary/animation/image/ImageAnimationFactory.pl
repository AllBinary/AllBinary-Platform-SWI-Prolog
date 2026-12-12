% Generated Code Do Not Modify

jclass('JcImageAnimationFactory', 'JcBaseImageAnimationFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcImageAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcImageAnimationFactory', s, jm_createFactory, [l_image],
    [nop,
        ret(new('JcImageAnimationFactory', [l_image, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), 0, 0, scall('JcAnimationBehaviorFactory', jm_getInstance, [])]))]).

    
jmethod('JcImageAnimationFactory', s, jnew, [l_image, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcImageAnimationFactory', jinit_JcImageAnimationFactory, [l_image, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcImageAnimationFactory', i, jinit_JcImageAnimationFactory, [l_image, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory]))]).

    
jmethod('JcImageAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        local(l_openGLUtil, scall('JcOpenGLUtil', jm_getInstance, [])),
        set(l_scaledImage, send(l_openGLUtil, jm_addImage, [l_scaledImage])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAdjustedImageAnimation', [l_scaledImage, fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcImageAnimation', [l_scaledImage, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

