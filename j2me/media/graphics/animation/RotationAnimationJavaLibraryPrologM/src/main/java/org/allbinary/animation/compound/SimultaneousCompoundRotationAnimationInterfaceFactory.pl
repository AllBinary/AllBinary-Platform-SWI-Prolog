% Generated Code Do Not Modify

jclass('JcSimultaneousCompoundRotationAnimationInterfaceFactory', 'JcCompoundAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.compound', class).

jmethod('JcSimultaneousCompoundRotationAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcCompoundAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimationInterfaceFactory', s, jnew, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [ret(alloc('JcSimultaneousCompoundRotationAnimationInterfaceFactory', jinit_JcSimultaneousCompoundRotationAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory], false))]).

jmethod('JcSimultaneousCompoundRotationAnimationInterfaceFactory', i, jinit_JcSimultaneousCompoundRotationAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JcCompoundAnimationInterfaceFactory', jinit_JcCompoundAnimationInterfaceFactory, [l_basicAnimationInterfaceFactoryInterfaceArray, l_animationBehaviorFactory])),
        if(eq(l_animationBehaviorFactory, scall('JcAnimationBehaviorFactory', jm_getInstance, [])), [
            do(scall('JcForcedLogUtil', jm_log, ["Using default AnimationBehaviorFactory with IndexedAnimationFactory", this]))], [])]).

    
jmethod('JcSimultaneousCompoundRotationAnimationInterfaceFactory', i, jm_createArray, [l_size],
    [nop,
        ret(newarr([l_size], null))]).

    
jmethod('JcSimultaneousCompoundRotationAnimationInterfaceFactory', i, jm_createAnimation, [l_animationInterfaceArray],
    [nop,
        ret(new('JcSimultaneousCompoundRotationAnimation', [l_animationInterfaceArray, send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

