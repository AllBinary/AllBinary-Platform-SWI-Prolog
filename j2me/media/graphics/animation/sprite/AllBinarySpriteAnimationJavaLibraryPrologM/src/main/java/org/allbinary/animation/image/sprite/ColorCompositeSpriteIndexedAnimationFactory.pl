% Generated Code Do Not Modify

jclass('JcColorCompositeSpriteIndexedAnimationFactory', 'JcBaseImageAnimationFactory', ['JcProceduralAnimationInterfaceFactoryInterface'], [f_animationFactorySpriteScaleUtil = null, f_basicColorArray = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcColorCompositeSpriteIndexedAnimationFactory', s, jclinit, [],
    [nop,
        do(scall('JcBaseImageAnimationFactory', jclinit, []))]).

    
jmethod('JcColorCompositeSpriteIndexedAnimationFactory', s, jnew, [l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory],
    [ret(alloc('JcColorCompositeSpriteIndexedAnimationFactory', jinit_JcColorCompositeSpriteIndexedAnimationFactory, [l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory], false))]).

jmethod('JcColorCompositeSpriteIndexedAnimationFactory', i, jinit_JcColorCompositeSpriteIndexedAnimationFactory, [l_image, l_basicColorArray, l_width, l_height, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcBaseImageAnimationFactory', jinit_JcBaseImageAnimationFactory, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_width, l_height, 0, 0, l_animationBehaviorFactory])),
        set(fld(this, f_animationFactorySpriteScaleUtil), scall('JcAnimationFactorySpriteScaleUtil', jm_getInstance, [])),
        set(fld(this, f_basicColorArray), l_basicColorArray)]).

    
jmethod('JcColorCompositeSpriteIndexedAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        local(l_sprite, send(fld(this, f_animationFactorySpriteScaleUtil), jm_createImage, [send(this, jm_getImage, []), fld(fld(this, f_animationFactoryInitializationVisitor), f_width), fld(fld(this, f_animationFactoryInitializationVisitor), f_height), fld(fld(this, f_scaleProperties), f_scaleWidth), fld(fld(this, f_scaleProperties), f_scaleHeight)])),
        ret(new('JcSpriteIndexedAnimation', [l_sprite, send(this, jm_getImage, []), fld(this, f_basicColorArray), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcColorCompositeSpriteIndexedAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(send(this, jm_getInstance, [0]))]).

