% Generated Code Do Not Modify

jclass('JcAnimationInterfaceFactoryInterfaceComposite', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_animationInterfaceFactoryInterfaceArray = null], [], 'org.allbinary.animation', class).

jmethod('JcAnimationInterfaceFactoryInterfaceComposite', s, jclinit, [],
    [nop]).

    
jmethod('JcAnimationInterfaceFactoryInterfaceComposite', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray],
    [ret(alloc('JcAnimationInterfaceFactoryInterfaceComposite', jinit_JcAnimationInterfaceFactoryInterfaceComposite, [l_basicAnimationInterfaceFactoryInterfaceArray], false))]).

jmethod('JcAnimationInterfaceFactoryInterfaceComposite', i, jinit_JcAnimationInterfaceFactoryInterfaceComposite, [l_basicAnimationInterfaceFactoryInterfaceArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_animationInterfaceFactoryInterfaceArray), l_basicAnimationInterfaceFactoryInterfaceArray)]).

    
jmethod('JcAnimationInterfaceFactoryInterfaceComposite', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))]).

    
jmethod('JcAnimationInterfaceFactoryInterfaceComposite', i, jm_getAnimationInterfaceFactoryInterfaceArray, [],
    [nop,
        ret(fld(this, f_animationInterfaceFactoryInterfaceArray))]).

    
jmethod('JcAnimationInterfaceFactoryInterfaceComposite', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

