% Generated Code Do Not Modify

jclass('JcSpriteIndexedAnimationFactory', 'JcBaseImageAnimationFactory', ['JcProceduralAnimationInterfaceFactoryInterface'], [f_animationFactorySpriteScaleUtil = null, f_basicColorArray = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcSpriteIndexedAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcSpriteIndexedAnimationFactory', s, jm_createCWHDXY, [l_image, l_basicColorArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        ret(new('JcSpriteIndexedAnimationFactory', [l_image, l_basicColorArray, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory]))]).

    
jmethod('JcSpriteIndexedAnimationFactory', s, jm_createCWH, [l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory],
    [nop,
        local(l_spriteIndexedAnimationFactory, new('JcSpriteIndexedAnimationFactory', [l_image, l_basicColorArray, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        do(send(l_spriteIndexedAnimationFactory, jm_initHWH, [])),
        ret(l_spriteIndexedAnimationFactory)]).

    
jmethod('JcSpriteIndexedAnimationFactory', s, jm_createWH, [l_image, l_width, l_height, l_animationBehaviorFactory],
    [nop,
        ret(new('JcSpriteIndexedAnimationFactory', [l_image, fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ZERO_ARRAY), scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcSpriteIndexedAnimationFactory', s, jnew, [l_image, l_basicColorArray, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcSpriteIndexedAnimationFactory', jinit_JcSpriteIndexedAnimationFactory, [l_image, l_basicColorArray, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcSpriteIndexedAnimationFactory', i, jinit_JcSpriteIndexedAnimationFactory, [l_image, l_basicColorArray, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory])),
        set(fld(this, f_animationFactorySpriteScaleUtil), scall('JcAnimationFactorySpriteScaleUtil', jm_getInstance, [])),
        set(fld(this, f_basicColorArray), fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ZERO_ARRAY)),
        set(fld(this, f_basicColorArray), l_basicColorArray)]).

    
jmethod('JcSpriteIndexedAnimationFactory', i, jm_initHWH, [],
    [nop,
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), neg(i, bin(i, shr, fld(fld(this, f_animationFactoryInitializationVisitor), f_width), 2))),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), neg(i, bin(i, shr, fld(fld(this, f_animationFactoryInitializationVisitor), f_height), 2))),
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), bin(i, add, fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 3))], [])]).

    
jmethod('JcSpriteIndexedAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_sprite, send(fld(this, f_animationFactorySpriteScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            ret(new('JcAdjustedSpriteIndexedAnimation', [l_sprite, send(this, jm_getImage, []), fld(this, f_basicColorArray), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcSpriteIndexedAnimation', [l_sprite, send(this, jm_getImage, []), fld(this, f_basicColorArray), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcSpriteIndexedAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(send(this, jm_getInstance, [0]))]).

