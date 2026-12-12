% Generated Code Do Not Modify

jclass('JcOneRowSpriteIndexedAnimationFactory', 'JcBaseImageAnimationFactory', [], [f_animationFactorySpriteScaleUtil = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcOneRowSpriteIndexedAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', s, jm_createFactoryDX, [l_image, l_dx, l_animationBehaviorFactory],
    [nop,
        local(l_oneRowSpriteIndexedAnimationFactory, new('JcOneRowSpriteIndexedAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getHeight, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory])),
        do(send(l_oneRowSpriteIndexedAnimationFactory, jm_initW, [l_dx])),
        ret(l_oneRowSpriteIndexedAnimationFactory)]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', s, jm_createFactoryDXY, [l_image, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        local(l_oneRowSpriteIndexedAnimationFactory, new('JcOneRowSpriteIndexedAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getHeight, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory])),
        do(send(l_oneRowSpriteIndexedAnimationFactory, jm_init, [l_dx, l_dy])),
        ret(l_oneRowSpriteIndexedAnimationFactory)]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', s, jm_createFactoryWH, [l_image, l_width, l_height, l_animationBehaviorFactory],
    [nop,
        ret(new('JcOneRowSpriteIndexedAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', s, jm_createFactory, [l_image, l_animationBehaviorFactory],
    [nop,
        ret(new('JcOneRowSpriteIndexedAnimationFactory', [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), send(l_image, jm_getHeight, []), send(l_image, jm_getHeight, []), 0, 0, l_animationBehaviorFactory]))]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', s, jnew, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [ret(alloc('JcOneRowSpriteIndexedAnimationFactory', jinit_JcOneRowSpriteIndexedAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory], false))]).

jmethod('JcOneRowSpriteIndexedAnimationFactory', i, jinit_JcOneRowSpriteIndexedAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, l_sequenceArray, l_width, l_height, l_dx, l_dy, l_animationBehaviorFactory])),
        set(fld(this, f_animationFactorySpriteScaleUtil), scall('JcAnimationFactorySpriteScaleUtil', jm_getInstance, []))]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), l_dx),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), l_dy)]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', i, jm_initW, [l_dx],
    [nop,
        do(send(this, jm_init, [l_dx, 0])),
        set(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), bin(i, add, fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), neg(i, bin(i, shr, fld(fld(this, f_animationFactoryInitializationVisitor), f_width), 2))))]).

    
jmethod('JcOneRowSpriteIndexedAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_sprite, send(fld(this, f_animationFactorySpriteScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        if(or(ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), 0), ne(fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), 0)), [
            ret(new('JcAdjustedSpriteIndexedAnimation', [l_sprite, send(this, jm_getImage, []), fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ZERO_ARRAY), fld(fld(this, f_animationFactoryInitializationVisitor), f_dx), fld(fld(this, f_animationFactoryInitializationVisitor), f_dy), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))], [
            ret(new('JcSpriteIndexedAnimation', [l_sprite, send(this, jm_getImage, []), fld(scall('JcBasicColorUtil', jm_getInstance, []), f_ZERO_ARRAY), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

