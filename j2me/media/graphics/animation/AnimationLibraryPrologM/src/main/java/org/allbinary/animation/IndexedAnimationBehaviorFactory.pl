% Generated Code Do Not Modify

jclass('JcIndexedAnimationBehaviorFactory', 'JcAnimationBehaviorFactory', [], [f_frameDelayTime = 0, f_loopTotal = 0], [], 'org.allbinary.animation', class).

jmethod('JcIndexedAnimationBehaviorFactory', s, jclinit, [],
    [nop,
        do(scall('JcAnimationBehaviorFactory', jclinit, []))]).

    
jmethod('JcIndexedAnimationBehaviorFactory', s, jnew, [l_loopTotal, l_frameDelayTime],
    [ret(alloc('JcIndexedAnimationBehaviorFactory', jinit_JcIndexedAnimationBehaviorFactory, [l_loopTotal, l_frameDelayTime], false))]).

jmethod('JcIndexedAnimationBehaviorFactory', i, jinit_JcIndexedAnimationBehaviorFactory, [l_loopTotal, l_frameDelayTime],
    [nop,
        do(nv(this, 'JcAnimationBehaviorFactory', jinit_JcAnimationBehaviorFactory, [])),
        set(fld(this, f_loopTotal), l_loopTotal),
        set(fld(this, f_frameDelayTime), l_frameDelayTime)]).

    
jmethod('JcIndexedAnimationBehaviorFactory', i, jm_getOrCreateInstance, [],
    [nop,
        ret(new('JcIndexedAnimationBehavior', [fld(this, f_loopTotal), fld(this, f_frameDelayTime)]))]).

