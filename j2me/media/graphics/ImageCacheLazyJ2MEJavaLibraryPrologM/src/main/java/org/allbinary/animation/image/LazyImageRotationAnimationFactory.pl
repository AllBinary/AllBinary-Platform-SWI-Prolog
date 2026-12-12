% Generated Code Do Not Modify

jclass('JcLazyImageRotationAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface'], [f_layoutIndex = 0, f_animationInterfaceFactoryInterface = null, f_scaleProperties = null], [], 'org.allbinary.animation.image', class).

jmethod('JcLazyImageRotationAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcLazyImageRotationAnimationFactory', s, jnew, [l_layoutIndex, l_associatedLazyAnimationId, l_animationInterfaceFactoryInterface],
    [ret(alloc('JcLazyImageRotationAnimationFactory', jinit_JcLazyImageRotationAnimationFactory, [l_layoutIndex, l_associatedLazyAnimationId, l_animationInterfaceFactoryInterface], false))]).

jmethod('JcLazyImageRotationAnimationFactory', i, jinit_JcLazyImageRotationAnimationFactory, [l_layoutIndex, l_associatedLazyAnimationId, l_animationInterfaceFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_scaleProperties), sf('JcScaleProperties', 'instance')),
        set(fld(this, f_layoutIndex), l_layoutIndex),
        set(fld(this, f_animationInterfaceFactoryInterface), l_animationInterfaceFactoryInterface),
        set(fld(scall('JcImageCacheFactory', jm_getInstance, []), f_hasAnyLazyAnimationFactories), true),
        if(eq(fld(fld(this, f_animationInterfaceFactoryInterface), f_animationBehaviorFactory), scall('JcAnimationBehaviorFactory', jm_getInstance, [])), [
            do(scall('JcForcedLogUtil', jm_log, ["Using default AnimationBehaviorFactory with IndexedAnimationFactory", this]))], [])]).

    
jmethod('JcLazyImageRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        if(send(send(fld(this, f_animationInterfaceFactoryInterface), jm_getImage, []), jm_isReady, []), [
            do(send(fld(this, f_animationInterfaceFactoryInterface), jm_setInitialScale, [fld(this, f_scaleProperties)])),
            ret(send(fld(this, f_animationInterfaceFactoryInterface), jm_getInstance, [l_instanceId]))], [
            ret(new('JcLazyImageRotationAnimation', [fld(this, f_layoutIndex), l_instanceId, fld(this, f_scaleProperties), fld(this, f_animationInterfaceFactoryInterface), send(fld(fld(this, f_animationInterfaceFactoryInterface), f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))])]).

    
jmethod('JcLazyImageRotationAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop,
        set(fld(this, f_scaleProperties), l_scaleProperties)]).

