% Generated Code Do Not Modify

jclass('JcAutoCompoundRotationAnimationInterfaceFactory', 'JcCompoundAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.compound', class).

jmethod('JcAutoCompoundRotationAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcCompoundAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcAutoCompoundRotationAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcAutoCompoundRotationAnimationInterfaceFactory', jinit_JcAutoCompoundRotationAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcAutoCompoundRotationAnimationInterfaceFactory', i, jinit_JcAutoCompoundRotationAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcCompoundAnimationInterfaceFactory', jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory]))]).

    
jmethod('JcAutoCompoundRotationAnimationInterfaceFactory', i, jm_createArray, [l_size],
    [nop,
        ret(newarr([l_size], null))]).

    
jmethod('JcAutoCompoundRotationAnimationInterfaceFactory', i, jm_createAnimation, [l_animationInterfaceArray],
    [nop,
        ret(new('JcAutoCompoundRotationAnimation', [l_animationInterfaceArray, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

