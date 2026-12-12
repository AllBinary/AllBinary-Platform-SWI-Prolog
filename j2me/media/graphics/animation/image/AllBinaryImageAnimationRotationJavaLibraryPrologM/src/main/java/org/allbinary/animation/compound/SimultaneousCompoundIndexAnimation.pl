% Generated Code Do Not Modify

jclass('JcSimultaneousCompoundIndexAnimation', 'JcIndexedAnimation', [], [f_animationInterfaceArray = null], [], 'org.allbinary.animation.compound', class).

jmethod('JcSimultaneousCompoundIndexAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', s, jnew, [l_animationInterfaceArray, l_animationBehavior],
    [ret(alloc('JcSimultaneousCompoundIndexAnimation', jinit_JcSimultaneousCompoundIndexAnimation, [l_animationInterfaceArray, l_animationBehavior], false))]).

jmethod('JcSimultaneousCompoundIndexAnimation', i, jinit_JcSimultaneousCompoundIndexAnimation, [l_animationInterfaceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_setFrame, [l_frameIndex],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_setFrame, [l_frameIndex]))])]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getFrame, []))]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getAnimationSize, []))]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_getSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getSize, []))]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_previousFrame, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_previousFrame, []))])]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_nextFrame, [],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_nextFrame, []))])]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintXY, [l_graphics, l_x, l_y]))])]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))])]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_set, [l_gl],
    [nop,
        for([local(l_index, alen(fld(this, f_animationInterfaceArray)))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_set, [l_gl]))])]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_getAnimationInterfaceArray, [],
    [nop,
        ret(fld(this, f_animationInterfaceArray))]).

    
jmethod('JcSimultaneousCompoundIndexAnimation', i, jm_setAnimationInterfaceArray, [l_animationInterfaceArray],
    [nop,
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray)]).

