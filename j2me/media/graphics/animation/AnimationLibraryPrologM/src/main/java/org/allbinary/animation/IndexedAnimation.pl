% Generated Code Do Not Modify

jclass('JcIndexedAnimation', 'JcAnimation', ['JcIndexedAnimationInterface'], [f_logUtil = null, f_commonStrings = null, f_animationBehaviorP = null], [], 'org.allbinary.animation', class).

jmethod('JcIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcIndexedAnimation', s, jnew, [l_animationBehavior],
    [ret(alloc('JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior], false))]).

jmethod('JcIndexedAnimation', i, jinit_JcIndexedAnimation, [l_animationBehavior],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_animationBehaviorP), l_animationBehavior)]).

    
jmethod('JcIndexedAnimation', i, jm_getAnimationBehavior, [],
    [nop,
        ret(fld(this, f_animationBehaviorP))]).

    
jmethod('JcIndexedAnimation', i, jm_reset, [],
    [nop,
        do(send(fld(this, f_animationBehaviorP), jm_reset, [])),
        do(send(this, jm_setFrame, [0]))]).

    
jmethod('JcIndexedAnimation', i, jm_setFrame, [l_index],
    [nop]).

    
jmethod('JcIndexedAnimation', i, jm_getFrame, [],
    [nop,
        ret(0)]).

    
jmethod('JcIndexedAnimation', i, jm_getAnimationSize, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcIndexedAnimation', i, jm_getSize, [],
    [nop,
        ret(0)]).

    
jmethod('JcIndexedAnimation', i, jm_previousFrame, [],
    [nop]).

    
jmethod('JcIndexedAnimation', i, jm_isLastFrame, [],
    [nop,
        if(eq(send(this, jm_getFrame, []), bin(i, sub, send(this, jm_getSize, []), 1)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcIndexedAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcIndexedAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcIndexedAnimation', i, jm_setState, [l_indexedAnimation],
    [nop,
        do(send(this, jm_setFrame, [send(l_indexedAnimation, jm_getFrame, [])])),
        do(send(this, jm_setDx, [send(l_indexedAnimation, jm_getDx, [])])),
        do(send(this, jm_setDy, [send(l_indexedAnimation, jm_getDy, [])]))]).

    
jmethod('JcIndexedAnimation', i, jm_getWidth, [],
    [nop,
        ret(0)]).

    
jmethod('JcIndexedAnimation', i, jm_getHeight, [],
    [nop,
        ret(0)]).

