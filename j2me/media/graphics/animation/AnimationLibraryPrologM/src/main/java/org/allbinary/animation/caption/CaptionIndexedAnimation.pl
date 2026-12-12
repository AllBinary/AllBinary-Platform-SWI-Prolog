% Generated Code Do Not Modify

jclass('JcCaptionIndexedAnimation', 'JcIndexedAnimation', [], [f_animationInterface = null, f_movieIndexedAnimationInterface = null, f_captionDx = 0, f_captionDy = 0, f_dx = 0, f_dy = 0, f_time = 0, f_END_EVENT = null, f_timeDelayHelper = null, f_player = null], [], 'org.allbinary.animation.caption', class).

jmethod('JcCaptionIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcCaptionIndexedAnimation', s, jnew, [l_animationInterface, l_movieIndexedAnimationInterface, l_player, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehavior],
    [ret(alloc('JcCaptionIndexedAnimation', jinit_JcCaptionIndexedAnimation, [l_animationInterface, l_movieIndexedAnimationInterface, l_player, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehavior], false))]).

jmethod('JcCaptionIndexedAnimation', i, jinit_JcCaptionIndexedAnimation, [l_animationInterface, l_movieIndexedAnimationInterface, l_player, l_captionDx, l_captionDy, l_dx, l_dy, l_time, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_movieIndexedAnimationInterface), l_movieIndexedAnimationInterface),
        set(fld(this, f_captionDx), l_captionDx),
        set(fld(this, f_captionDy), l_captionDy),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy),
        set(fld(this, f_time), l_time),
        set(fld(this, f_END_EVENT), new('JcAllBinaryEventObject', [this])),
        local(l_timePerFrame, bin(i, div, fld(this, f_time), send(this, jm_getSize, []))),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [l_timePerFrame])),
        set(fld(this, f_player), l_player),
        do(send(fld(this, f_player), jm_start, []))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_nextFrame, [],
    [nop,
        if(send(fld(this, f_timeDelayHelper), jm_isTime, [fld(scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, []), f_startTime)]), [
            do(send(fld(this, f_movieIndexedAnimationInterface), jm_nextFrame, []))], []),
        if(send(this, jm_isLastFrame, []), [
            do(send(scall('JcAnimationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_END_EVENT)]))], [])]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_isLastFrame, [],
    [nop,
        if(eq(send(fld(this, f_movieIndexedAnimationInterface), jm_getFrame, []), bin(i, sub, send(this, jm_getSize, []), 1)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_movieIndexedAnimationInterface), jm_previousFrame, []))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_movieIndexedAnimationInterface), jm_setFrame, [l_index]))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_movieIndexedAnimationInterface), jm_getFrame, []))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_movieIndexedAnimationInterface), jm_getSize, []))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_captionDx)), bin(i, add, l_y, fld(this, f_captionDy))])),
        do(send(fld(this, f_movieIndexedAnimationInterface), jm_paintXY, [l_graphics, bin(i, add, bin(i, add, l_x, fld(this, f_captionDx)), fld(this, f_dx)), bin(i, add, bin(i, add, l_y, fld(this, f_captionDy)), fld(this, f_dy))]))]).

    
jmethod('JcCaptionIndexedAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, bin(i, add, l_x, fld(this, f_captionDx)), bin(i, add, l_y, fld(this, f_captionDy)), l_z])),
        do(send(fld(this, f_movieIndexedAnimationInterface), jm_paintThreedXYZ, [l_graphics, bin(i, add, bin(i, add, l_x, fld(this, f_captionDx)), fld(this, f_dx)), bin(i, add, bin(i, add, l_y, fld(this, f_captionDy)), fld(this, f_dy)), l_z]))]).

