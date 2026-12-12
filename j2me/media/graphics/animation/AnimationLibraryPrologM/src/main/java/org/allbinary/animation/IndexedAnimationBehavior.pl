% Generated Code Do Not Modify

jclass('JcIndexedAnimationBehavior', 'JcAnimationBehavior', [], [f_frameDelayTime = 0, f_loopTotal = 0, f_elapsedTime = 0, f_loopIndex = 0], [], 'org.allbinary.animation', class).

jmethod('JcIndexedAnimationBehavior', s, jclinit, [],
    [nop,
        do(scall('JcAnimationBehavior', jclinit, []))]).

    
jmethod('JcIndexedAnimationBehavior', s, jnew, [l_loopTotal, l_frameDelayTime],
    [ret(alloc('JcIndexedAnimationBehavior', jinit_JcIndexedAnimationBehavior, [l_loopTotal, l_frameDelayTime], false))]).

jmethod('JcIndexedAnimationBehavior', i, jinit_JcIndexedAnimationBehavior, [l_loopTotal, l_frameDelayTime],
    [nop,
        do(nv(this, 'JcAnimationBehavior', jinit_JcAnimationBehavior, [])),
        set(fld(this, f_loopTotal), l_loopTotal),
        set(fld(this, f_frameDelayTime), l_frameDelayTime)]).

    
jmethod('JcIndexedAnimationBehavior', i, jm_reset, [],
    [nop,
        set(fld(this, f_loopIndex), 0)]).

