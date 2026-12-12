% Generated Code Do Not Modify

jclass('JcRotationAnimationFactory', 'JObject', ['JcAnimationInterfaceFactoryInterface', 'JcProceduralAnimationInterfaceFactoryInterface'], [f_totalAngle = 0, f_angleIncrement = 0], [], 'org.allbinary.animation', class).

jmethod('JcRotationAnimationFactory', s, jclinit, [],
    [nop]).

    
jmethod('JcRotationAnimationFactory', s, jm_createFactory, [],
    [nop,
        local(l_totalAngle, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)),
        ret(new('JcRotationAnimationFactory', [l_totalAngle, conv(s, bin(i, div, conv(i, l_totalAngle), send(scall('JcGameConfigurationCentral', jm_getInstance, []), jm_getGameControlFidelity, [])))]))]).

    
jmethod('JcRotationAnimationFactory', s, jnew, [l_totalAngle, l_angleIncrement],
    [ret(alloc('JcRotationAnimationFactory', jinit_JcRotationAnimationFactory, [l_totalAngle, l_angleIncrement], false))]).

jmethod('JcRotationAnimationFactory', i, jinit_JcRotationAnimationFactory, [l_totalAngle, l_angleIncrement],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_totalAngle), l_totalAngle),
        set(fld(this, f_angleIncrement), l_angleIncrement)]).

    
jmethod('JcRotationAnimationFactory', i, jm_getInstance, [l_instanceId],
    [nop,
        ret(scall('JcNullRotationAnimation', jm_createTotalAngle, [scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(this, f_totalAngle), scall('JcAnimationBehavior', jm_getInstance, [])]))]).

    
jmethod('JcRotationAnimationFactory', i, jm_getInstanceAnimation, [l_animationInterface],
    [nop,
        ret(scall('JcNullRotationAnimation', jm_createTotalAngle, [scall('JcAngleInfo', jm_getInstance, [fld(this, f_angleIncrement)]), fld(this, f_totalAngle), scall('JcAnimationBehavior', jm_getInstance, [])]))]).

    
jmethod('JcRotationAnimationFactory', i, jm_setInitialScale, [l_scaleProperties],
    [nop]).

