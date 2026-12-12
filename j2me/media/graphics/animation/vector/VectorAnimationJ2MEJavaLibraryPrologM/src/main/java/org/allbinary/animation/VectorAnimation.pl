% Generated Code Do Not Modify

jclass('JcVectorAnimation', 'JcIndexedAnimation', ['JcVectorAnimationInterface'], [f_currentPoints = null, f_circularIndexUtil = null], [], 'org.allbinary.animation', class).

jmethod('JcVectorAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcVectorAnimation', s, jm_createVectorAnimation, [l_currentPoints2, l_basicColor, l_animationBehavior],
    [nop,
        local(l_currentPoints, newarr([1, alen(l_currentPoints2), 2], 0)),
        local(l_size, alen(l_currentPoints2)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(idx(idx(l_currentPoints, 0), l_index), 0), idx(idx(l_currentPoints2, l_index), 0)),
            set(idx(idx(idx(l_currentPoints, 0), l_index), 1), idx(idx(l_currentPoints2, l_index), 1))]),
        ret(new('JcVectorAnimation', [l_currentPoints, l_basicColor, l_animationBehavior]))]).

    
jmethod('JcVectorAnimation', s, jnew, [l_currentPoints, l_basicColor, l_animationBehavior],
    [ret(alloc('JcVectorAnimation', jinit_JcVectorAnimation, [l_currentPoints, l_basicColor, l_animationBehavior], false))]).

jmethod('JcVectorAnimation', i, jinit_JcVectorAnimation, [l_currentPoints, l_basicColor, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_currentPoints), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_INT_ARRAY_ARRAY_ARRAY)),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [0])),
        do(send(this, jm_setPoints, [l_currentPoints])),
        do(send(this, jm_setBasicColorP, [l_basicColor]))]).

    
jmethod('JcVectorAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getBasicColorP, []), null), ne(send(send(this, jm_getBasicColorP, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcIndexedAnimation', jm_setBasicColorP, [l_basicColor])),
        if(l_changed, [
            do(send(this, jm_updateModifiers, []))], [])]).

    
jmethod('JcVectorAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getChangeBasicColor, []), null), ne(send(send(this, jm_getChangeBasicColor, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcIndexedAnimation', jm_changeBasicColor, [l_basicColor])),
        if(l_changed, [
            do(send(this, jm_updateModifiers, []))], [])]).

    
jmethod('JcVectorAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        local(l_changed, false),
        if(ne(fld(this, f_alphaP), l_alpha), [
            set(l_changed, true)], []),
        do(sup(this, 'JcIndexedAnimation', jm_setAlpha, [l_alpha])),
        if(l_changed, [
            do(send(this, jm_updateModifiers, []))], [])]).

    
jmethod('JcVectorAnimation', i, jm_setScale, [l_scaleX, l_scaleY],
    [nop]).

    
jmethod('JcVectorAnimation', i, jm_setMaxScale, [l_maxScaleX, l_maxScaleY],
    [nop]).

    
jmethod('JcVectorAnimation', i, jm_updateModifiers, [],
    [nop]).

    
jmethod('JcVectorAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcVectorAnimation', i, jm_getSize, [],
    [nop,
        ret(alen(fld(this, f_currentPoints)))]).

    
jmethod('JcVectorAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcVectorAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcVectorAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcVectorAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_previous, []))]).

    
jmethod('JcVectorAnimation', i, jm_paintVectors, [l_graphics, l_x, l_y],
    [nop,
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

    
jmethod('JcVectorAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, fld(this, f_basicColor)])),
        do(send(this, jm_paintVectors, [l_graphics, l_x, l_y]))]).

    
jmethod('JcVectorAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getIndex, []))]).

    
jmethod('JcVectorAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index]))]).

    
jmethod('JcVectorAnimation', i, jm_getPoints, [l_frame],
    [nop,
        ret(idx(fld(this, f_currentPoints), l_frame))]).

    
jmethod('JcVectorAnimation', i, jm_setPoints, [l_currentPoints],
    [nop,
        set(fld(this, f_currentPoints), l_currentPoints),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [alen(l_currentPoints)]))]).

    
jmethod('JcVectorAnimation', i, jm_getBasicColorP, [],
    [nop,
        ret(sup(this, 'JcIndexedAnimation', jm_getBasicColorP, []))]).

