% Generated Code Do Not Modify

jclass('JcVectorRotationAnimation', 'JcVectorBaseRotationAnimation', [], [], [], 'org.allbinary.animation', class).

jmethod('JcVectorRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcVectorBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcVectorRotationAnimation', s, jnew, [l_currentPoints, l_basicColor, l_animationBehavior],
    [ret(alloc('JcVectorRotationAnimation', jinit_JcVectorRotationAnimation, [l_currentPoints, l_basicColor, l_animationBehavior], false))]).

jmethod('JcVectorRotationAnimation', i, jinit_JcVectorRotationAnimation, [l_currentPoints, l_basicColor, l_animationBehavior],
    [nop,
        do(nv(this, 'JcVectorBaseRotationAnimation', jinit_JcVectorBaseRotationAnimation, [scall('JcAngleInfo', jm_getInstance, [conv(s, bin(i, div, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), alen(l_currentPoints)))]), l_currentPoints, l_basicColor, l_animationBehavior])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(this, jm_getFrame, [])]))]).

    
jmethod('JcVectorRotationAnimation', i, jm_setFrameByDirection, [l_direction],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getFrameAngle, [l_direction])),
        do(send(this, jm_adjustFrameToAngle, [l_angle]))]).

    
jmethod('JcVectorRotationAnimation', i, jm_setFrameToAngle, [l_angle],
    [nop,
        do(send(this, jm_adjustFrameToAngle, [l_angle]))]).

    
jmethod('JcVectorRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcVectorBaseRotationAnimation', jm_setFrame, [l_index])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(this, jm_getFrame, [])]))]).

    
jmethod('JcVectorRotationAnimation', i, jm_adjustFrame, [l_newAngle],
    [nop,
        do(send(this, jm_setFrame, [send(fld(this, f_frameUtil), jm_getFrameForAngle, [l_newAngle, conv(i, send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getAngleIncrement, []))])]))]).

    
jmethod('JcVectorRotationAnimation', i, jm_adjustFrameToAngle, [l_newAngle],
    [nop,
        do(send(this, jm_adjustFrame, [send(l_newAngle, jm_getValue, [])]))]).

