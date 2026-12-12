% Generated Code Do Not Modify

jclass('JcAutoCompoundRotationAnimation', 'JcRotationAnimation', ['JcCompoundAnimationInterface'], [f_animationInterfaceArray = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcAutoCompoundRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', s, jnew, [l_animationInterfaceArray, l_animationBehavior],
    [ret(alloc('JcAutoCompoundRotationAnimation', jinit_JcAutoCompoundRotationAnimation, [l_animationInterfaceArray, l_animationBehavior], false))]).

jmethod('JcAutoCompoundRotationAnimation', i, jinit_JcAutoCompoundRotationAnimation, [l_animationInterfaceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [scall('JcAngleInfo', jm_getInstance, [fld(scall('JcAngleFactory', jm_getInstance, []), f_QUARTER_TOTAL_ANGLE)]), scall('JcCircularIndexUtil', jm_createInstance, [4]), l_animationBehavior])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [alen(fld(this, f_animationInterfaceArray))]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_setFrame, [l_index]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_getFrame, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_getAnimationSize, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_getSize, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_previous, [])),
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_previousFrame, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_nextFrame, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_previousRotation, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_nextRotation, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_paintXY, [l_graphics, l_x, l_y]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getCurrentAnimation, [],
    [nop,
        ret(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_nextAnimation, [],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        do(send(this, jm_setFrame, [l_frame]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_previousAnimation, [],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        do(send(fld(this, f_circularIndexUtil), jm_previous, [])),
        do(send(this, jm_setFrame, [l_frame]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_setAnimation, [l_index],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index])),
        do(send(this, jm_setFrame, [l_frame]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_setFrameByDirection, [l_direction],
    [nop,
        if(any([and(ne(l_direction, null), not(inst(l_direction, 'JcDirection')))]), [ret(sup(this, 'JcRotationAnimation', jm_setFrameByDirection, [l_direction]))], []),
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_setFrameByDirection, [l_direction]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_setFrameToAngle, [l_angle],
    [nop,
        if(any([and(ne(l_angle, null), not(inst(l_angle, 'JcAngle')))]), [ret(sup(this, 'JcRotationAnimation', jm_setFrameToAngle, [l_angle]))], []),
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_setFrameToAngle, [l_angle]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_adjustFrameToAngle, [l_newAngle],
    [nop,
        if(any([and(ne(l_newAngle, null), not(inst(l_newAngle, 'JcAngle')))]), [ret(sup(this, 'JcRotationAnimation', jm_adjustFrameToAngle, [l_newAngle]))], []),
        do(send(this, jm_adjustFrame, [send(l_newAngle, jm_getValue, [])]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_adjustFrame, [l_angle],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_adjustFrame, [l_angle]))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getAngleInfoP, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_getAngleInfoP, []))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_getAnimationInterfaceArray, [],
    [nop,
        ret(fld(this, f_animationInterfaceArray))]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_setAnimationInterfaceArray, [l_animationInterfaceArray],
    [nop,
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

    
jmethod('JcAutoCompoundRotationAnimation', i, jm_set, [l_gl],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_set, [l_gl]))])]).

