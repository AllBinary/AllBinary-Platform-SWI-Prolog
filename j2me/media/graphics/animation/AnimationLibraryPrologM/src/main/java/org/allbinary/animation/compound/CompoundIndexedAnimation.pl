% Generated Code Do Not Modify

jclass('JcCompoundIndexedAnimation', 'JcIndexedAnimation', ['JcCompoundAnimationInterface'], [f_circularIndexUtil = null, f_animationInterfaceArray = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcCompoundIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcCompoundIndexedAnimation', s, jnew, [l_animationInterfaceArray, l_animationBehavior],
    [ret(alloc('JcCompoundIndexedAnimation', jinit_JcCompoundIndexedAnimation, [l_animationInterfaceArray, l_animationBehavior], false))]).

jmethod('JcCompoundIndexedAnimation', i, jinit_JcCompoundIndexedAnimation, [l_animationInterfaceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [alen(fld(this, f_animationInterfaceArray))]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_setFrame, [l_index],
    [nop,
        local(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        do(send(l_indexedAnimation, jm_setFrame, [l_index]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_getFrame, [],
    [nop,
        local(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        ret(send(l_indexedAnimation, jm_getFrame, []))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_getSize, [],
    [nop,
        local(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        ret(send(l_indexedAnimation, jm_getSize, []))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_previousFrame, [],
    [nop,
        local(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, []))),
        do(send(l_indexedAnimation, jm_previousFrame, []))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_nextFrame, []))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_paintXY, [l_graphics, l_x, l_y]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        do(send(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])), jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_getCurrentAnimation, [],
    [nop,
        ret(idx(fld(this, f_animationInterfaceArray), send(fld(this, f_circularIndexUtil), jm_getIndex, [])))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_nextAnimation, [],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        do(send(fld(this, f_circularIndexUtil), jm_next, [])),
        do(send(this, jm_setFrame, [l_frame]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_previousAnimation, [],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        do(send(fld(this, f_circularIndexUtil), jm_previous, [])),
        do(send(this, jm_setFrame, [l_frame]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_setAnimation, [l_index],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index])),
        do(send(this, jm_setFrame, [l_frame]))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_getAnimationInterfaceArray, [],
    [nop,
        ret(fld(this, f_animationInterfaceArray))]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_setAnimationInterfaceArray, [l_animationInterfaceArray],
    [nop,
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

    
jmethod('JcCompoundIndexedAnimation', i, jm_set, [l_gl],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_set, [l_gl]))])]).

