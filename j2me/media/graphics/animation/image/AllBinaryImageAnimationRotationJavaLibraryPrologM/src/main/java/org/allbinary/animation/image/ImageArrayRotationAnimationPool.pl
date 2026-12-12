% Generated Code Do Not Modify

jclass('JcImageArrayRotationAnimationPool', 'JcBasicArrayListResetablePool', [], [], ['IMAGE_ROTATION_ANIMATION_POOL' = null], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayRotationAnimationPool', s, jclinit, [],
    [nop,
        do(scall('JcBasicArrayListResetablePool', jclinit, [])),
        set(sf('JcImageArrayRotationAnimationPool', 'IMAGE_ROTATION_ANIMATION_POOL'), new('JcImageArrayRotationAnimationPool', [new('JcImageArrayRotationAnimationCacheableInterfaceFactory', [])]))]).

    
jmethod('JcImageArrayRotationAnimationPool', s, jnew, [l_cacheableInterfaceFactoryInterface],
    [ret(alloc('JcImageArrayRotationAnimationPool', jinit_JcImageArrayRotationAnimationPool, [l_cacheableInterfaceFactoryInterface], false))]).

jmethod('JcImageArrayRotationAnimationPool', i, jinit_JcImageArrayRotationAnimationPool, [l_cacheableInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JcBasicArrayListResetablePool', jinit_JcBasicArrayListResetablePool, [l_cacheableInterfaceFactoryInterface]))]).

    
jmethod('JcImageArrayRotationAnimationPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageArrayRotationAnimationPool', 'IMAGE_ROTATION_ANIMATION_POOL'))]).

    
jmethod('JcImageArrayRotationAnimationPool', i, jm_remove, [l_key],
    [nop,
        local(l_cacheableInterface, sup(this, 'JcBasicArrayListResetablePool', jm_remove, [l_key])),
        local(l_allBinaryImageRotationAnimationInfo, l_key),
        local(l_imageArrayRotationAnimationCacheable, l_cacheableInterface),
        do(send(l_imageArrayRotationAnimationCacheable, jm_setImageArray, [send(l_allBinaryImageRotationAnimationInfo, jm_getImageArray, [])])),
        ret(l_cacheableInterface)]).

