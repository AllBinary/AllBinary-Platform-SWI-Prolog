% Generated Code Do Not Modify

jclass('JcNullRotationAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [f_NULL_ROTATION_ANIMATION_ARRAY = null, f_NULL_ANIMATION = null], ['NULL_ROTATION_ANIMATION_FACTORY' = null], 'org.allbinary.animation', class).

jmethod('JcNullRotationAnimationFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullRotationAnimationFactory', 'NULL_ROTATION_ANIMATION_FACTORY'), new('JcNullRotationAnimationFactory', []))]).

    
jmethod('JcNullRotationAnimationFactory', s, jnew, [],
    [ret(alloc('JcNullRotationAnimationFactory', jinit_JcNullRotationAnimationFactory, [], false))]).

jmethod('JcNullRotationAnimationFactory', i, jinit_JcNullRotationAnimationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_ROTATION_ANIMATION_ARRAY), newarr([0], null)),
        set(fld(this, f_NULL_ANIMATION), new('JcNullRotationAnimation2', []))]).

    
jmethod('JcNullRotationAnimationFactory', s, jm_getFactoryInstance, [],
    [nop,
        ret(sf('JcNullRotationAnimationFactory', 'NULL_ROTATION_ANIMATION_FACTORY'))]).

    
jmethod('JcNullRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(fld(this, f_NULL_ANIMATION))]).

    
jmethod('JcNullRotationAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(fld(this, f_NULL_ANIMATION))]).

    
jmethod('JcNullRotationAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

