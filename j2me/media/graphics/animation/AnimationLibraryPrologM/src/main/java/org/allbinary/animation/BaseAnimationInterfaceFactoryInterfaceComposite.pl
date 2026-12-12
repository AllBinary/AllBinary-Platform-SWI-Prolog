% Generated Code Do Not Modify

jclass('JcBaseAnimationInterfaceFactoryInterfaceComposite', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_basicAnimationInterfaceFactoryInterfaceArray = null], [], 'org.allbinary.animation', class).

jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', s, jclinit, [],
    [nop]).

    
jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray],
    [ret(alloc('JcBaseAnimationInterfaceFactoryInterfaceComposite', jinit_JcBaseAnimationInterfaceFactoryInterfaceComposite, [l_basicAnimationInterfaceFactoryInterfaceArray], false))]).

jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', i, jinit_JcBaseAnimationInterfaceFactoryInterfaceComposite, [l_basicAnimationInterfaceFactoryInterfaceArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray), l_basicAnimationInterfaceFactoryInterfaceArray)]).

    
jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))]).

    
jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', i, jm_getBasicAnimationInterfaceFactoryInterfaceArray, [],
    [nop,
        ret(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray))]).

    
jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', i, jm_setBasicAnimationInterfaceFactoryInterfaceArray, [l_basicAnimationInterfaceFactoryInterfaceArray],
    [nop,
        set(fld(this, f_basicAnimationInterfaceFactoryInterfaceArray), l_basicAnimationInterfaceFactoryInterfaceArray)]).

    
jmethod('JcBaseAnimationInterfaceFactoryInterfaceComposite', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

