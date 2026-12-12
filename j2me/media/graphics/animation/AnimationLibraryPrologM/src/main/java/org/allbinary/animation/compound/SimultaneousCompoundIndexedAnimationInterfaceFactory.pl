% Generated Code Do Not Modify

jclass('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', 'JcCompoundAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.compound', class).

jmethod('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcCompoundAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', jinit_JcSimultaneousCompoundIndexedAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', i, jinit_JcSimultaneousCompoundIndexedAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcCompoundAnimationInterfaceFactory', jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory]))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', i, jm_createArray, [l_size],
    [nop,
        ret(newarr([l_size], null))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimationInterfaceFactory', i, jm_createAnimation, [l_animationArray],
    [nop,
        ret(new('JcSimultaneousCompoundIndexedAnimation', [l_animationArray, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

