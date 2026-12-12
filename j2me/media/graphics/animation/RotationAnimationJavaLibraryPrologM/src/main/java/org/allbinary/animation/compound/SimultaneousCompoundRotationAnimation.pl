% Generated Code Do Not Modify

jclass('JcSimultaneousCompoundRotationAnimation', 'JcRotationAnimation', [], [f_animationInterfaceArray = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcSimultaneousCompoundRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', s, jnew, [l_animationInterfaceArray, l_animationBehavior],
    [ret(alloc('JcSimultaneousCompoundRotationAnimation', jinit_JcSimultaneousCompoundRotationAnimation, [l_animationInterfaceArray, l_animationBehavior], false))]).

jmethod('JcSimultaneousCompoundRotationAnimation', i, jinit_JcSimultaneousCompoundRotationAnimation, [l_animationInterfaceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [scall('JcAngleInfo', jm_getInstance, [fld(scall('JcAngleFactory', jm_getInstance, []), f_QUARTER_TOTAL_ANGLE)]), scall('JcCircularIndexUtil', jm_createInstance, [4]), l_animationBehavior])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_setFrame, [l_frameIndex],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_setFrame, [l_frameIndex]))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getFrame, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getAnimationSize, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_getSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getSize, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_previousFrame, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_previousFrame, []))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_nextFrame, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_nextFrame, []))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_previousRotation, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_previousRotation, []))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_nextRotation, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_nextRotation, []))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintXY, [l_graphics, l_x, l_y]))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_setFrameByDirection, [l_direction],
    [nop,
        if(any([and(ne(l_direction, null), not(inst(l_direction, 'JcDirection')))]), [ret(sup(this, 'JcRotationAnimation', jm_setFrameByDirection, [l_direction]))], []),
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_setFrameByDirection, [l_direction]))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_setFrameToAngle, [l_angle],
    [nop,
        if(any([and(ne(l_angle, null), not(inst(l_angle, 'JcAngle')))]), [ret(sup(this, 'JcRotationAnimation', jm_setFrameToAngle, [l_angle]))], []),
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_setFrameToAngle, [l_angle]))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_adjustFrameToAngle, [l_newAngle],
    [nop,
        if(any([and(ne(l_newAngle, null), not(inst(l_newAngle, 'JcAngle')))]), [ret(sup(this, 'JcRotationAnimation', jm_adjustFrameToAngle, [l_newAngle]))], []),
        do(send(this, jm_adjustFrame, [send(l_newAngle, jm_getValue, [])]))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_adjustFrame, [l_angle],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_adjustFrame, [l_angle]))])]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_getAngleInfoP, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getAngleInfoP, []))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_getAnimationInterfaceArray, [],
    [nop,
        ret(fld(this, f_animationInterfaceArray))]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_setAnimationInterfaceArray, [l_animationInterfaceArray],
    [nop,
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

    
jmethod('JcSimultaneousCompoundRotationAnimation', i, jm_set, [l_gl],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_set, [l_gl]))])]).

