% Generated Code Do Not Modify

jclass('JcAllBinarySpriteRotationAnimationFactory', 'JcBaseImageAnimationFactory', ['JcProceduralAnimationInterfaceFactoryInterface'], [f_animationFactorySpriteScaleUtil = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jm_createWHDY, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_spriteRotationAnimationFactory, new('JcAllBinarySpriteRotationAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), bin(i, shr, send(l_image, jm_getHeight, []), 2), bin(i, shr, send(l_image, jm_getHeight, []), 2), 0, 0, l_animationBehaviorFactory])),
        do(send(l_spriteRotationAnimationFactory, jm_initWH, [l_dx, l_dy])),
        ret(l_spriteRotationAnimationFactory)]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jm_createWH, [l_image, l_animationBehaviorFactory],
    [nop,
        ret(scall('JcAllBinarySpriteRotationAnimationFactory', jm_createWHDY, [l_image, 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jm_createDXY, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_spriteRotationAnimationFactory, new('JcAllBinarySpriteRotationAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getHeight, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory])),
        do(send(l_spriteRotationAnimationFactory, jm_init, [l_dx, l_dy])),
        ret(l_spriteRotationAnimationFactory)]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jm_createDXYQ, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_spriteRotationAnimationFactory, new('JcAllBinarySpriteRotationAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), bin(i, shr, send(l_image, jm_getHeight, []), 2), bin(i, shr, send(l_image, jm_getHeight, []), 2), 0, 0, l_animationBehaviorFactory])),
        do(send(l_spriteRotationAnimationFactory, jm_init, [l_dx, l_dy])),
        ret(l_spriteRotationAnimationFactory)]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jm_createQ, [l_image, l_animationBehaviorFactory],
    [nop,
        ret(new('JcAllBinarySpriteRotationAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), bin(i, shr, send(l_image, jm_getHeight, []), 2), bin(i, shr, send(l_image, jm_getHeight, []), 2), 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jm_createWHF, [l_image, l_animationBehaviorFactory],
    [nop,
        ret(new('JcAllBinarySpriteRotationAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getHeight, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', s, jnew, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcAllBinarySpriteRotationAnimationFactory', jinit_JcAllBinarySpriteRotationAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcAllBinarySpriteRotationAnimationFactory', i, jinit_JcAllBinarySpriteRotationAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory])),
        set(fld(this, f_animationFactorySpriteScaleUtil), scall('JcAnimationFactorySpriteScaleUtil', jm_getInstance, [])),
        if(eq(l_animationBehaviorFactory, scall('JcAnimationBehaviorFactory', jm_getInstance, [])), [
            do(scall('JcForcedLogUtil', jm_log, ["Using default AnimationBehaviorFactory with IndexedAnimationFactory", this]))], [])]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy)]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', i, jm_initWH, [l_dx, l_dy],
    [nop,
        do(send(this, jm_init, [l_dx, l_dy])),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), bin(i, add, fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), bin(i, div, neg(i, fld(fld(this, f_animationFactoryInitializationVisitor), f_width)), 5))),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), bin(i, add, fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), bin(i, div, neg(i, fld(fld(this, f_animationFactoryInitializationVisitor), f_height)), 5)))]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_sprite, send(fld(this, f_animationFactorySpriteScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            ret(new('JcAllBinaryAdjustedSpriteRotationAnimation', [l_sprite, send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcAllBinarySpriteRotationAnimation', [l_sprite, send(this, jm_getImage, []), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcAllBinarySpriteRotationAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(send(this, jm_getInstance, [0]))]).

