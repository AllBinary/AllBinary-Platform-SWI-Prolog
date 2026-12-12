% Generated Code Do Not Modify

jclass('JcImageArraySingletonAnimationInterfaceFactory', 'JcSingletonAnimationInterfaceFactory', [], [], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArraySingletonAnimationInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcSingletonAnimationInterfaceFactory', jclinit, []))]).

    
jmethod('JcImageArraySingletonAnimationInterfaceFactory', s, jnew, [l_imageArray],
    [ret(alloc('JcImageArraySingletonAnimationInterfaceFactory', jinit_JcImageArraySingletonAnimationInterfaceFactory, [l_imageArray], false))]).

jmethod('JcImageArraySingletonAnimationInterfaceFactory', i, jinit_JcImageArraySingletonAnimationInterfaceFactory, [l_imageArray],
    [nop,
        do(nv(this, 'JcSingletonAnimationInterfaceFactory', jinit_JcSingletonAnimationInterfaceFactory, [new('JcImageArrayAnimation', [l_imageArray, scall('JcAnimationBehavior', jm_getInstance, [])])]))]).

