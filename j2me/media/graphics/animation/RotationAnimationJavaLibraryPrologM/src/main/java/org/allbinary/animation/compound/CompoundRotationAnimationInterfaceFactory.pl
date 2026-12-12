% Generated Code Do Not Modify

jclass('JcCompoundRotationAnimationInterfaceFactory', 'JcCompoundAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.compound', class).

jmethod('JcCompoundRotationAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcCompoundAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcCompoundRotationAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcCompoundRotationAnimationInterfaceFactory', jinit_JcCompoundRotationAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcCompoundRotationAnimationInterfaceFactory', i, jinit_JcCompoundRotationAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcCompoundAnimationInterfaceFactory', jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory])),
        if(eq(l_animationBehaviorFactory, scall('JcAnimationBehaviorFactory', jm_getInstance, [])), [
            do(scall('JcForcedLogUtil', jm_log, ["Using default AnimationBehaviorFactory with IndexedAnimationFactory", this]))], [])]).

    
jmethod('JcCompoundRotationAnimationInterfaceFactory', i, jm_createArray, [l_size],
    [nop,
        ret(newarr([l_size], null))]).

    
jmethod('JcCompoundRotationAnimationInterfaceFactory', i, jm_createAnimation, [l_animationInterfaceArray],
    [nop,
        ret(new('JcCompoundRotationAnimation', [l_animationInterfaceArray, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

