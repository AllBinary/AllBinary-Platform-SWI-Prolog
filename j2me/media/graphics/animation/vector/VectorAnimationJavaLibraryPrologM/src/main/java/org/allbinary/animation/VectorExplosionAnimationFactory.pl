% Generated Code Do Not Modify

jclass('JcVectorExplosionAnimationFactory', 'JObject', ['JcProceduralAnimationInterfaceFactoryInterface'], [f_vectorExplosionGenerator = null, f_basicColor = null, f_animationBehaviorFactory = null], [], 'org.allbinary.animation', class).

jmethod('JcVectorExplosionAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcVectorExplosionAnimationFactory', s, jnew, [l_basicColor, l_animationBehaviorFactory],
    [ret(alloc('JcVectorExplosionAnimationFactory', jinit_JcVectorExplosionAnimationFactory, [l_basicColor, l_animationBehaviorFactory], false))]).

jmethod('JcVectorExplosionAnimationFactory', i, jinit_JcVectorExplosionAnimationFactory, [l_basicColor, l_animationBehaviorFactory],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_vectorExplosionGenerator), scall('JcVectorExplosionGenerator', jm_getInstance, [])),
        set(fld(this, f_basicColor), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)),
        set(fld(this, f_animationBehaviorFactory), l_animationBehaviorFactory),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcVectorExplosionAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        local(l_vectorRotationAnimationInterface, l_animationInterface),
        local(l_frame, send(l_vectorRotationAnimationInterface, jm_getFrame, [])),
        local(l_framePoints, send(l_vectorRotationAnimationInterface, jm_getPoints, [l_frame])),
        local(l_points, send(fld(this, f_vectorExplosionGenerator), jm_getInstance, [l_framePoints, 6, fld(fld(this, f_vectorExplosionGenerator), f_ROTATION)])),
        ret(new('JcVectorRotationAnimation', [l_points, send(this, jm_getBasicColorP, []), send(fld(this, f_animationBehaviorFactory), jm_getOrCreateInstance, [])]))]).

    
jmethod('JcVectorExplosionAnimationFactory', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        set(fld(this, f_basicColor), l_basicColor)]).

    
jmethod('JcVectorExplosionAnimationFactory', i, jm_getBasicColorP, [],
    [nop,
        ret(fld(this, f_basicColor))]).

