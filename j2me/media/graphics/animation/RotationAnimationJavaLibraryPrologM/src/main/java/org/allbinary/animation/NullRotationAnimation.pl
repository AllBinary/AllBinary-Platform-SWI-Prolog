% Generated Code Do Not Modify

jclass('JcNullRotationAnimation', 'JcRotationAnimation', [], [], [], 'org.allbinary.animation', class).

jmethod('JcNullRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcNullRotationAnimation', s, jm_createTotalAngle, [l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        ret(new('JcNullRotationAnimation', [l_angleInfo, scall('JcCircularIndexUtil', jm_createInstance, [bin(i, div, l_totalAngle, send(send(l_angleInfo, jm_getAngleIncrementInfo, []), jm_getAngleIncrement, []))]), l_animationBehavior]))]).

    
jmethod('JcNullRotationAnimation', s, jm_createQuarter, [l_animationBehavior],
    [nop,
        ret(new('JcNullRotationAnimation', [scall('JcAngleInfo', jm_getInstance, [fld(scall('JcAngleFactory', jm_getInstance, []), f_QUARTER_TOTAL_ANGLE)]), scall('JcCircularIndexUtil', jm_createInstance, [4]), l_animationBehavior]))]).

    
jmethod('JcNullRotationAnimation', s, jnew, [l_angleInfo, l_circularIndexUtil, l_animationBehavior],
    [ret(alloc('JcNullRotationAnimation', jinit_JcNullRotationAnimation, [l_angleInfo, l_circularIndexUtil, l_animationBehavior], false))]).

jmethod('JcNullRotationAnimation', i, jinit_JcNullRotationAnimation, [l_angleInfo, l_circularIndexUtil, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [l_angleInfo, l_circularIndexUtil, l_animationBehavior]))]).

    
jmethod('JcNullRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(0)]).

