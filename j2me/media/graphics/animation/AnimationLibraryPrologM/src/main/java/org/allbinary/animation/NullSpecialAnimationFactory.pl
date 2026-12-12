% Generated Code Do Not Modify

jclass('JcNullSpecialAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [], ['NULL_SPECIAL_ANIMATION_FACTORY' = null], 'org.allbinary.animation', class).

jmethod('JcNullSpecialAnimationFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullSpecialAnimationFactory', 'NULL_SPECIAL_ANIMATION_FACTORY'), new('JcNullSpecialAnimationFactory', []))]).

    
jmethod('JcNullSpecialAnimationFactory', s, jnew, [],
    [ret(alloc('JcNullSpecialAnimationFactory', jinit_JcNullSpecialAnimationFactory, [], false))]).

jmethod('JcNullSpecialAnimationFactory', i, jinit_JcNullSpecialAnimationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullSpecialAnimationFactory', s, jm_getFactoryInstance, [],
    [nop,
        ret(sf('JcNullSpecialAnimationFactory', 'NULL_SPECIAL_ANIMATION_FACTORY'))]).

    
jmethod('JcNullSpecialAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(scall('JcSpecialAnimation', jm_getInstance, []))]).

    
jmethod('JcNullSpecialAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(scall('JcSpecialAnimation', jm_getInstance, []))]).

    
jmethod('JcNullSpecialAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

