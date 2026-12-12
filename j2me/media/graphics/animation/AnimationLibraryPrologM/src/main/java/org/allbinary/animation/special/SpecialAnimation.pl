% Generated Code Do Not Modify

jclass('JcSpecialAnimation', 'JcIndexedAnimation', ['JcSpecialAnimationInterface'], [], ['NULL_SPECIAL_ANIMATION' = null], 'org.allbinary.animation.special', class).

jmethod('JcSpecialAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, [])),
        set(sf('JcSpecialAnimation', 'NULL_SPECIAL_ANIMATION'), new('JcSpecialAnimation', [new('JcIndexedAnimationBehavior', [1, 250])]))]).

    
jmethod('JcSpecialAnimation', s, jm_getInstance, [],
    [nop,
        ret(sf('JcSpecialAnimation', 'NULL_SPECIAL_ANIMATION'))]).

    
jmethod('JcSpecialAnimation', s, jnew, [l_animationBehavior],
    [ret(alloc('JcSpecialAnimation', jinit_JcSpecialAnimation, [l_animationBehavior], false))]).

jmethod('JcSpecialAnimation', i, jinit_JcSpecialAnimation, [l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior]))]).

    
jmethod('JcSpecialAnimation', i, jm_nextFrame, [],
    [nop,
        local(l_indexedAnimationBehavior, fld(this, f_animationBehaviorP)),
        do(pre(fld(l_indexedAnimationBehavior, f_loopIndex), i, 1))]).

    
jmethod('JcSpecialAnimation', i, jm_setLastFrame, [],
    [nop]).

    
jmethod('JcSpecialAnimation', i, jm_isComplete, [],
    [nop,
        ret(false)]).

    
jmethod('JcSpecialAnimation', i, jm_open, [],
    [nop]).

    
jmethod('JcSpecialAnimation', i, jm_close, [],
    [nop]).

    
jmethod('JcSpecialAnimation', i, jm_process, [],
    [nop]).

