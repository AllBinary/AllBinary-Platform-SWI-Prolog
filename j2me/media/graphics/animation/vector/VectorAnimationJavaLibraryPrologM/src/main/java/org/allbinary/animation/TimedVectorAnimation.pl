% Generated Code Do Not Modify

jclass('JcTimedVectorAnimation', 'JcVectorAnimation', [], [f_timeElapsedHelper = null], [], 'org.allbinary.animation', class).

jmethod('JcTimedVectorAnimation', s, jclinit, [],
    [nop,
        do(scall('JcVectorAnimation', jclinit, []))]).

    
jmethod('JcTimedVectorAnimation', s, jnew, [l_currentPoints, l_basicColor, l_animationBehavior],
    [ret(alloc('JcTimedVectorAnimation', jinit_JcTimedVectorAnimation, [l_currentPoints, l_basicColor, l_animationBehavior], false))]).

jmethod('JcTimedVectorAnimation', i, jinit_JcTimedVectorAnimation, [l_currentPoints, l_basicColor, l_animationBehavior],
    [nop,
        do(nv(this, 'JcVectorAnimation', jinit_JcVectorAnimation, [l_currentPoints, l_basicColor, l_animationBehavior])),
        set(fld(this, f_timeElapsedHelper), new('JcTimeDelayHelper', [200]))]).

    
jmethod('JcTimedVectorAnimation', i, jm_nextFrame, [],
    [nop,
        if(send(fld(this, f_timeElapsedHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            do(sup(this, 'JcVectorAnimation', jm_nextFrame, []))], [])]).

