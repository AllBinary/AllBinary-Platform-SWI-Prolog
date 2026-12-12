% Generated Code Do Not Modify

jclass('JcSingletonAnimationInterfaceFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [f_animationInterface = null], [], 'org.allbinary.animation', class).

jmethod('JcSingletonAnimationInterfaceFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcSingletonAnimationInterfaceFactory', s, jnew, [l_animationInterface],
    [ret(alloc('JcSingletonAnimationInterfaceFactory', jinit_JcSingletonAnimationInterfaceFactory, [l_animationInterface], false))]).

jmethod('JcSingletonAnimationInterfaceFactory', i, jinit_JcSingletonAnimationInterfaceFactory, [l_animationInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcSingletonAnimationInterfaceFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcSingletonAnimationInterfaceFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcSingletonAnimationInterfaceFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

