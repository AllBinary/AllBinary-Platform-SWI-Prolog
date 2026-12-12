% Generated Code Do Not Modify

jclass('JcVectorBaseRotationAnimation', 'JcRotationAnimation', ['JcVectorAnimationInterface'], [f_currentPoints = null], [], 'org.allbinary.animation', class).

jmethod('JcVectorBaseRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcVectorBaseRotationAnimation', s, jnew, [l_angleInfo, l_currentPoints, l_basicColor, l_animationBehavior],
    [ret(alloc('JcVectorBaseRotationAnimation', jinit_JcVectorBaseRotationAnimation, [l_angleInfo, l_currentPoints, l_basicColor, l_animationBehavior], false))]).

jmethod('JcVectorBaseRotationAnimation', i, jinit_JcVectorBaseRotationAnimation, [l_angleInfo, l_currentPoints, l_basicColor, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [l_angleInfo, scall('JcCircularIndexUtil', jm_createInstance, [bin(i, div, 360, conv(i, send(send(l_angleInfo, jm_getAngleIncrementInfo, []), jm_getAngleIncrement, [])))]), l_animationBehavior])),
        set(fld(this, f_currentPoints), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY_ARRAY)),
        do(send(this, jm_setPoints, [l_currentPoints])),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getIndex, []))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index]))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_previous, []))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_getSize, [],
    [nop,
        ret(alen(fld(this, f_currentPoints)))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, fld(this, f_basicColor)])),
        try([
            local(l_nextPointX, 0),
            local(l_nextPointY, 0),
            local(l_nextPoint, null),
            local(l_point, null),
            local(l_currentPointsFrame, idx(fld(this, f_currentPoints), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
            local(l_size, alen(l_currentPointsFrame)),
            local(l_index, bin(i, sub, l_size, 2)),
            while(cmp(ge, pre(l_index, i, -1), 0), [
                set(l_nextPoint, idx(l_currentPointsFrame, l_index)),
                set(l_point, idx(l_currentPointsFrame, bin(i, add, l_index, 1))),
                set(l_nextPointX, idx(l_nextPoint, 0)),
                set(l_nextPointY, idx(l_nextPoint, 1)),
                if(ne(l_nextPointX, 1000), [
                    do(send(l_graphics, jm_drawLine, [bin(i, add, idx(l_point, 0), l_x), bin(i, add, idx(l_point, 1), l_y), bin(i, add, l_nextPointX, l_x), bin(i, add, l_nextPointY, l_y)]))], [
                    do(pre(l_index, i, -1))])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "paintVectors", l_e]))])], none)]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_getPoints, [l_frame],
    [nop,
        ret(idx(fld(this, f_currentPoints), l_frame))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_setPoints, [l_currentPoints],
    [nop,
        set(fld(this, f_currentPoints), l_currentPoints),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [alen(fld(this, f_currentPoints))]))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcRotationAnimation', jm_getBasicColorP, []))]).

    
jmethod('JcVectorBaseRotationAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        do(sup(this, 'JcRotationAnimation', jm_setBasicColorP, [l_basicColor]))]).

