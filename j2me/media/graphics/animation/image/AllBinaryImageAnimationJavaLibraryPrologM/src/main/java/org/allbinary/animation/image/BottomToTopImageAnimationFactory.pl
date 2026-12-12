% Generated Code Do Not Modify

jclass('JcBottomToTopImageAnimationFactory', 'JcBaseImageAnimationFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcBottomToTopImageAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcBottomToTopImageAnimationFactory', s, jnew, [l_image, l_animationBehaviorFactory],
    [ret(alloc('JcBottomToTopImageAnimationFactory', jinit_JcBottomToTopImageAnimationFactory, [l_image, l_animationBehaviorFactory], false))]).

jmethod('JcBottomToTopImageAnimationFactory', i, jinit_JcBottomToTopImageAnimationFactory, [l_image, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getWidth, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcBottomToTopImageAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_scaledImage, send(fld(this, f_animationFactoryImageScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        ret(new('JcBottomToTopImageAnimation', [l_scaledImage, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

