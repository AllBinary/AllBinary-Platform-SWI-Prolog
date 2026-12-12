% Generated Code Do Not Modify

jclass('JcTopToBottomImageAnimationFactory', 'JcBaseImageAnimationFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcTopToBottomImageAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcTopToBottomImageAnimationFactory', s, jnew, [l_image, l_sequenceArray, l_animationBehaviorFactory],
    [ret(alloc('JcTopToBottomImageAnimationFactory', jinit_JcTopToBottomImageAnimationFactory, [l_image, l_sequenceArray, l_animationBehaviorFactory], false))]).

jmethod('JcTopToBottomImageAnimationFactory', i, jinit_JcTopToBottomImageAnimationFactory, [l_image, l_sequenceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcTopToBottomImageAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        ret(new('JcTopToBottomImageAnimation', [l_scaledImage, send(this, jm_getSequenceArray, []), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

