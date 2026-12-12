% Generated Code Do Not Modify

jclass('JcImageArrayRotationAnimationCacheableInterfaceFactory', 'JObject', ['JcCacheableInterfaceFactoryInterface'], [], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayRotationAnimationCacheableInterfaceFactory', s, jclinit, [],
    [nop]).

jmethod('JcImageArrayRotationAnimationCacheableInterfaceFactory', s, jnew, [],
    [ret(alloc('JcImageArrayRotationAnimationCacheableInterfaceFactory', jinit_JcImageArrayRotationAnimationCacheableInterfaceFactory, [], false))]).

jmethod('JcImageArrayRotationAnimationCacheableInterfaceFactory', i, jinit_JcImageArrayRotationAnimationCacheableInterfaceFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcImageArrayRotationAnimationCacheableInterfaceFactory', i, jm_getInstance, [l_key],
    [nop,
        ret(new('JcImageArrayRotationAnimationCacheable', [l_key, scall('JcAnimationBehavior', jm_getInstance, [])]))]).

