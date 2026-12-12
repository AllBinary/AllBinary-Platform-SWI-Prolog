% Generated Code Do Not Modify

jclass('JcImageRotationAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_angleIncrement = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcImageRotationAnimationFactory', s, jnew, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory],
    [ret(alloc('JcImageRotationAnimationFactory', jinit_JcImageRotationAnimationFactory, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory], false))]).

jmethod('JcImageRotationAnimationFactory', i, jinit_JcImageRotationAnimationFactory, [l_image, l_width, l_height, l_dx, l_dy, l_angleIncrement, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_angleIncrement), l_angleIncrement),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy)]).

    
jmethod('JcImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            do(send(fld(this, f_animationFactoryImageScaleUtil), jm_processAdjust, [this])),
            ret(new('JcAdjustedImageBaseRotationAnimation', [send(this, jm_getImage, []), scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcImageBaseRotationAnimation', [send(this, jm_getImage, []), scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcImageRotationAnimationFactory', i, jm_getAngleIncrementP, [],
    [nop,
        ret(fld(this, f_angleIncrement))]).

