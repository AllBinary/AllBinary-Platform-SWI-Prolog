% Generated Code Do Not Modify

jclass('JcNullAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [f_NULL_ANIMATION = null, f_EMPTY_ARRAY = null], ['NULL_NOT_FOR_USE_ANIMATION_FACTORY' = null, 'NULL_ANIMATION_FACTORY' = null], 'org.allbinary.animation', class).

jmethod('JcNullAnimationFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullAnimationFactory', 'NULL_NOT_FOR_USE_ANIMATION_FACTORY'), new('JcNullAnimationFactory', [])),
        set(sf('JcNullAnimationFactory', 'NULL_ANIMATION_FACTORY'), new('JcNullAnimationFactory', []))]).

    
jmethod('JcNullAnimationFactory', s, jnew, [],
    [ret(alloc('JcNullAnimationFactory', jinit_JcNullAnimationFactory, [], false))]).

jmethod('JcNullAnimationFactory', i, jinit_JcNullAnimationFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NULL_ANIMATION), anon(1, 'JcAnon_org_allbinary_animation_NullAnimationFactory_1', 'JcAnimation', [], [m(jm_paintXY, [l_graphics, l_x, l_y], [nop])], [])),
        set(fld(this, f_EMPTY_ARRAY), newarr([0], null))]).

    
jmethod('JcNullAnimationFactory', s, jm_getFactoryInstance, [],
    [nop,
        ret(sf('JcNullAnimationFactory', 'NULL_ANIMATION_FACTORY'))]).

    
jmethod('JcNullAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(fld(this, f_NULL_ANIMATION))]).

    
jmethod('JcNullAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(fld(this, f_NULL_ANIMATION))]).

    
jmethod('JcNullAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

jclass('JcAnon_org_allbinary_animation_NullAnimationFactory_1', 'JcAnimation', [], [jcap = []], [], 'org.allbinary.animation', anonymous).

