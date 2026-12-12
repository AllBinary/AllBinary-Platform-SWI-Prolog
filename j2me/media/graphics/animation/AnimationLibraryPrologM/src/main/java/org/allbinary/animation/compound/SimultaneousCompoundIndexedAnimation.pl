% Generated Code Do Not Modify

jclass('JcSimultaneousCompoundIndexedAnimation', 'JcIndexedAnimation', [], [f_animationInterfaceArray = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcSimultaneousCompoundIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', s, jnew, [l_animationInterfaceArray, l_animationBehavior],
    [ret(alloc('JcSimultaneousCompoundIndexedAnimation', jinit_JcSimultaneousCompoundIndexedAnimation, [l_animationInterfaceArray, l_animationBehavior], false))]).

jmethod('JcSimultaneousCompoundIndexedAnimation', i, jinit_JcSimultaneousCompoundIndexedAnimation, [l_animationInterfaceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_setFrame, [l_frameIndex],
    [nop,
        local(l_indexedAnimation, null),
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), l_index)),
            do(send(l_indexedAnimation, jm_setFrame, [l_frameIndex]))])]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_getFrame, [],
    [nop,
        local(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), 0)),
        ret(send(l_indexedAnimation, jm_getFrame, []))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_getSize, [],
    [nop,
        local(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), 0)),
        ret(send(l_indexedAnimation, jm_getSize, []))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_previousFrame, [],
    [nop,
        local(l_indexedAnimation, null),
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_indexedAnimation, idx(fld(this, f_animationInterfaceArray), l_index)),
            do(send(l_indexedAnimation, jm_previousFrame, []))])]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_nextFrame, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_nextFrame, []))])]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        local(l_size, alen(fld(this, f_animationInterfaceArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintXY, [l_graphics, l_x, l_y]))])]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        local(l_size, alen(fld(this, f_animationInterfaceArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))])]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_getAnimationInterfaceArray, [],
    [nop,
        ret(fld(this, f_animationInterfaceArray))]).

    
jmethod('JcSimultaneousCompoundIndexedAnimation', i, jm_setAnimationInterfaceArray, [l_animationInterfaceArray],
    [nop,
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

