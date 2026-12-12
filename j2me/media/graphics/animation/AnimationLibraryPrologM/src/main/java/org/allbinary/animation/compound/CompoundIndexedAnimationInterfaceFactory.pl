% Generated Code Do Not Modify

jclass('JcCompoundIndexedAnimationInterfaceFactory', 'JcCompoundAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.compound', class).

jmethod('JcCompoundIndexedAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcCompoundAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcCompoundIndexedAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcCompoundIndexedAnimationInterfaceFactory', jinit_JcCompoundIndexedAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcCompoundIndexedAnimationInterfaceFactory', i, jinit_JcCompoundIndexedAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcCompoundAnimationInterfaceFactory', jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory]))]).

    
jmethod('JcCompoundIndexedAnimationInterfaceFactory', i, jm_createArray, [l_size],
    [nop,
        ret(newarr([l_size], null))]).

    
jmethod('JcCompoundIndexedAnimationInterfaceFactory', i, jm_createAnimation, [l_animationArray],
    [nop,
        ret(new('JcCompoundIndexedAnimation', [l_animationArray, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

