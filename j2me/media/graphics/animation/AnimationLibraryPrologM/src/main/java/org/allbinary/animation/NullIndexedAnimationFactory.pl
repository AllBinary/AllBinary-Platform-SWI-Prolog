% Generated Code Do Not Modify

jclass('JcNullIndexedAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [f_NULL_ANIMATION = null], ['NULL_INDEXED_ANIMATION_ARRAY' = null, 'NULL_INDEXED_ANIMATION_FACTORY' = null], 'org.allbinary.animation', class).

jmethod('JcNullIndexedAnimationFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullIndexedAnimationFactory', 'NULL_INDEXED_ANIMATION_ARRAY'), newarr([0], null)),
        set(sf('JcNullIndexedAnimationFactory', 'NULL_INDEXED_ANIMATION_FACTORY'), new('JcNullIndexedAnimationFactory', []))]).

    
jmethod('JcNullIndexedAnimationFactory', s, jnew, [],
    [ret(alloc('JcNullIndexedAnimationFactory', jinit_JcNullIndexedAnimationFactory, [], false))]).

jmethod('JcNullIndexedAnimationFactory', i, jinit_JcNullIndexedAnimationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_ANIMATION), new('JcNullIndexedAnimationInner', []))]).

    
jmethod('JcNullIndexedAnimationFactory', s, jm_getFactoryInstance, [],
    [nop,
        ret(sf('JcNullIndexedAnimationFactory', 'NULL_INDEXED_ANIMATION_FACTORY'))]).

    
jmethod('JcNullIndexedAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(fld(this, f_NULL_ANIMATION))]).

    
jmethod('JcNullIndexedAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(fld(this, f_NULL_ANIMATION))]).

    
jmethod('JcNullIndexedAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

