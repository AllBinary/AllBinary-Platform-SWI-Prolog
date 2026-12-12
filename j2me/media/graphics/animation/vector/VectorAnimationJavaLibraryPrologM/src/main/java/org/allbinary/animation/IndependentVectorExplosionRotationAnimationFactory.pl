% Generated Code Do Not Modify

jclass('JcIndependentVectorExplosionRotationAnimationFactory', 'JObject', ['JcProceduralAnimationInterfaceFactoryInterface'], [f_framePoints = null, f_vectorInfo = null, f_basicColor = null, f_vectorAnimationFactoryInterface = null, f_vectorExplosionGenerator = null], [], 'org.allbinary.animation', class).

jmethod('JcIndependentVectorExplosionRotationAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcIndependentVectorExplosionRotationAnimationFactory', s, jnew, [l_vectorInfo, l_basicColor, l_vectorAnimationFactoryInterface],
    [ret(alloc('JcIndependentVectorExplosionRotationAnimationFactory', jinit_JcIndependentVectorExplosionRotationAnimationFactory, [l_vectorInfo, l_basicColor, l_vectorAnimationFactoryInterface], false))]).

jmethod('JcIndependentVectorExplosionRotationAnimationFactory', i, jinit_JcIndependentVectorExplosionRotationAnimationFactory, [l_vectorInfo, l_basicColor, l_vectorAnimationFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_framePoints), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY_ARRAY)),
        set(fld(this, f_vectorExplosionGenerator), scall('JcVectorExplosionGenerator', jm_getInstance, [])),
        set(fld(this, f_vectorInfo), l_vectorInfo),
        set(fld(this, f_basicColor), l_basicColor),
        set(fld(this, f_vectorAnimationFactoryInterface), l_vectorAnimationFactoryInterface),
        do(send(this, jm_init, []))]).

    
jmethod('JcIndependentVectorExplosionRotationAnimationFactory', i, jm_init, [],
    [nop,
        set(fld(this, f_framePoints), send(scall('JcVectorRotationGenerator', jm_getInstance, []), jm_getInstance, [fld(this, f_vectorInfo)]))]).

    
jmethod('JcIndependentVectorExplosionRotationAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        local(l_frame, 0),
        if(ne(l_animationInterface, null), [
            local(l_rotationAnimationInterface, l_animationInterface),
            set(l_frame, send(l_rotationAnimationInterface, jm_getFrame, []))], []),
        local(l_points, send(fld(this, f_vectorExplosionGenerator), jm_getInstance, [idx(fld(this, f_framePoints), l_frame), 6, fld(fld(this, f_vectorExplosionGenerator), f_ROTATION)])),
        ret(send(fld(this, f_vectorAnimationFactoryInterface), jm_getInstance, [l_points, fld(this, f_basicColor)]))]).

