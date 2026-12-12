% Generated Code Do Not Modify

jclass('JcImageArrayRotationAnimationCacheable', 'JcAdjustedImageArrayRotationAnimation', ['JcCacheableInterface'], [], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayRotationAnimationCacheable', s, jclinit, [],
    [nop,
        do(scall('JcAdjustedImageArrayRotationAnimation', jclinit, []))]).

    
jmethod('JcImageArrayRotationAnimationCacheable', s, jnew, [l_anyType, l_animationBehavior],
    [ret(alloc('JcImageArrayRotationAnimationCacheable', jinit_JcImageArrayRotationAnimationCacheable, [l_anyType, l_animationBehavior], false))]).

jmethod('JcImageArrayRotationAnimationCacheable', i, jinit_JcImageArrayRotationAnimationCacheable, [l_anyType, l_animationBehavior],
    [nop,
        do(nv(this, 'JcAdjustedImageArrayRotationAnimation', jinit_JcAdjustedImageArrayRotationAnimation, [send(l_anyType, jm_getImageArray, []), send(l_anyType, jm_getAngleInfoP, []), send(l_anyType, jm_getTotalAngle, []), send(l_anyType, jm_getDx, []), send(l_anyType, jm_getDy, []), l_animationBehavior]))]).

    
jmethod('JcImageArrayRotationAnimationCacheable', i, jm_getKey, [],
    [nop,
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcImageArrayRotationAnimationCacheable', i, jm_toString, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

