% Generated Code Do Not Modify

jclass('JcImageArraySpecialAnimation', 'JcImageArrayAnimation', ['JcSpecialAnimationInterface'], [f_timeDelayHelper = null, f_loopCount = 0, f_loopCountTotal = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArraySpecialAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageArrayAnimation', jclinit, []))]).

    
jmethod('JcImageArraySpecialAnimation', s, jnew, [l_imageArray, l_animationBehavior],
    [ret(alloc('JcImageArraySpecialAnimation', jinit_JcImageArraySpecialAnimation, [l_imageArray, l_animationBehavior], false))]).

jmethod('JcImageArraySpecialAnimation', i, jinit_JcImageArraySpecialAnimation, [l_imageArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageArrayAnimation', jinit_JcImageArrayAnimation, [l_imageArray, l_animationBehavior])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [270])),
        set(fld(this, f_loopCount), 0),
        set(fld(this, f_loopCountTotal), 1),
        do(send(this, jm_reset, []))]).

    
jmethod('JcImageArraySpecialAnimation', i, jm_getLoopCount, [],
    [nop,
        ret(fld(this, f_loopCount))]).

    
jmethod('JcImageArraySpecialAnimation', i, jm_setLastFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [bin(i, sub, send(fld(this, f_circularIndexUtil), jm_getSize, []), 1)]))]).

    
jmethod('JcImageArraySpecialAnimation', i, jm_reset, [],
    [nop,
        do(send(this, jm_setFrame, [bin(i, sub, send(this, jm_getSize, []), 1)])),
        set(fld(this, f_loopCount), 0)]).

    
jmethod('JcImageArraySpecialAnimation', i, jm_nextFrame, [],
    [nop,
        if(cmp(gt, send(this, jm_getFrame, []), 0), [
            if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
                do(send(this, jm_previousFrame, [])),
                if(eq(send(this, jm_getFrame, []), 0), [
                    do(pre(fld(this, f_loopCount), i, 1))], [])], [])], [])]).

    
jmethod('JcImageArraySpecialAnimation', i, jm_isComplete, [],
    [nop,
        if(or(cmp(lt, fld(this, f_loopCount), fld(this, f_loopCountTotal)), ne(send(this, jm_getFrame, []), 0)), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcImageArraySpecialAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageArrayAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        set(l_x, bin(i, sub, send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_getLastHalfWidth, []), bin(i, shr, send(send(this, jm_getImage, [send(fld(this, f_circularIndexUtil), jm_getIndex, [])]), jm_getWidth, []), 1))),
        set(l_y, 5),
        do(sup(this, 'JcImageArrayAnimation', jm_paintXY, [l_graphics, l_x, l_y]))]).

