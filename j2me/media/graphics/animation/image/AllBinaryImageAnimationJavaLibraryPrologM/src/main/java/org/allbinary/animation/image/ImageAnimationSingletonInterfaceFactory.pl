% Generated Code Do Not Modify

jclass('JcImageAnimationSingletonInterfaceFactory', 'JcSingletonAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcImageAnimationSingletonInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcSingletonAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcImageAnimationSingletonInterfaceFactory', s, jnew, [l_animationInterface, l_width, l_height],
    [ret(alloc('JcImageAnimationSingletonInterfaceFactory', jinit_JcImageAnimationSingletonInterfaceFactory, [l_animationInterface, l_width, l_height], false))]).

jmethod('JcImageAnimationSingletonInterfaceFactory', i, jinit_JcImageAnimationSingletonInterfaceFactory, [l_animationInterface, l_width, l_height],
    [nop,
        do(nv(this, 'JcSingletonAnimationInterfaceFactory', jinit_JcSingletonAnimationInterfaceFactory, [new('JcImageAnimation', [send(scall('JcAnimationFrameToImageUtil', jm_getInstance, []), jm_getInstanceWH, [l_width, l_height, l_animationInterface]), scall('JcAnimationBehavior', jm_getInstance, [])])]))]).

