% Generated Code Do Not Modify

jclass('JcRotationAnimation', 'JcIndexedAnimation', ['JcRotationAnimationInterface'], [f_frameUtil = null, f_directionUtil = null, f_angleInfo = null, f_circularIndexUtil = null], [], 'org.allbinary.animation', class).

jmethod('JcRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcRotationAnimation', s, jnew, [l_angleInfo, l_circularIndexUtil, l_animationBehavior],
    [ret(alloc('JcRotationAnimation', jinit_JcRotationAnimation, [l_angleInfo, l_circularIndexUtil, l_animationBehavior], false))]).

jmethod('JcRotationAnimation', i, jinit_JcRotationAnimation, [l_angleInfo, l_circularIndexUtil, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_frameUtil), scall('JcFrameUtil', jm_getInstance, [])),
        set(fld(this, f_directionUtil), scall('JcDirectionUtil', jm_getInstance, [])),
        set(fld(this, f_angleInfo), l_angleInfo),
        set(fld(this, f_circularIndexUtil), l_circularIndexUtil)]).

    
jmethod('JcRotationAnimation', i, jm_nextRotationX, [],
    [nop]).

    
jmethod('JcRotationAnimation', i, jm_previousRotationX, [],
    [nop]).

    
jmethod('JcRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(fld(this, f_circularIndexUtil), jm_next, [])]))]).

    
jmethod('JcRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(fld(this, f_circularIndexUtil), jm_previous, [])]))]).

    
jmethod('JcRotationAnimation', i, jm_nextRotationZ, [],
    [nop]).

    
jmethod('JcRotationAnimation', i, jm_previousRotationZ, [],
    [nop]).

    
jmethod('JcRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index])),
        local(l_newFrame, send(fld(this, f_circularIndexUtil), jm_getIndex, [])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [l_newFrame]))]).

    
jmethod('JcRotationAnimation', i, jm_setFrameByDirection, [l_direction],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getFrameAngle, [l_direction])),
        do(send(this, jm_adjustFrameToAngle, [l_angle]))]).

    
jmethod('JcRotationAnimation', i, jm_setFrameToAngle, [l_angle],
    [nop,
        do(send(this, jm_adjustFrameToAngle, [l_angle]))]).

    
jmethod('JcRotationAnimation', i, jm_adjustFrameToAngle, [l_angle],
    [nop,
        do(send(this, jm_adjustFrame, [send(l_angle, jm_getValue, [])]))]).

    
jmethod('JcRotationAnimation', i, jm_adjustFrame, [l_angle],
    [nop,
        do(send(this, jm_setFrame, [send(fld(this, f_frameUtil), jm_getFrameForAngle, [l_angle, conv(i, send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getAngleIncrement, []))])]))]).

    
jmethod('JcRotationAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getIndex, []))]).

    
jmethod('JcRotationAnimation', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getSize, []))]).

    
jmethod('JcRotationAnimation', i, jm_getAngleInfoP, [],
    [nop,
        ret(fld(this, f_angleInfo))]).

    
jmethod('JcRotationAnimation', i, jm_toString, [],
    [nop,
        ret(send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [sup(this, 'JcIndexedAnimation', jm_toString, [])]), jm_append, ["circularIndexUtil: "]), jm_append, [send(fld(this, f_circularIndexUtil), jm_toString, [])]), jm_append, ["angleInfo: "]), jm_append, [send(fld(this, f_angleInfo), jm_toString, [])]), jm_toString, []))]).

