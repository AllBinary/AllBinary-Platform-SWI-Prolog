% Generated Code Do Not Modify

jclass('JcTitleAnimation', 'JcSpecialAnimation', [], [f_systemWrapper = null, f_deltaX = 0.0, f_deltaY = 0.0, f_deltaZ = 0.0, f_basicColorArray = null, f_dxArray = null, f_dyArray = null, f_widthP = 0, f_animationInterfaceArray = null, f_sizeP = 0, f_y = 0, f_lastFrameStartTime = 0, f_displayInfoSingleton = null, f_CLEAR_COLOR = null], [], 'org.allbinary.animation.special', class).

jmethod('JcTitleAnimation', s, jclinit, [],
    [nop,
        do(scall('JcSpecialAnimation', jclinit, []))]).

    
jmethod('JcTitleAnimation', s, jm_createAnimation, [l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width],
    [nop,
        ret(new('JcTitleAnimation', [l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, new('JcIndexedAnimationBehavior', [1, 250])]))]).

    
jmethod('JcTitleAnimation', s, jnew, [l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, l_animationBehavior],
    [ret(alloc('JcTitleAnimation', jinit_JcTitleAnimation, [l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, l_animationBehavior], false))]).

jmethod('JcTitleAnimation', i, jinit_JcTitleAnimation, [l_animationInterfaceArray, l_basicColorArray, l_dxArray, l_dyArray, l_y, l_width, l_animationBehavior],
    [nop,
        do(nv(this, 'JcSpecialAnimation', jinit_JcSpecialAnimation, [l_animationBehavior])),
        set(fld(this, f_systemWrapper), scall('JcABSystemWrapper', jm_getInstance, [])),
        set(fld(this, f_displayInfoSingleton), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_CLEAR_COLOR), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_CLEAR_COLOR)),
        set(fld(this, f_lastFrameStartTime), send(fld(this, f_systemWrapper), jm_currentTimeMillis, [])),
        set(fld(this, f_animationInterfaceArray), l_animationInterfaceArray),
        set(fld(this, f_sizeP), alen(fld(this, f_animationInterfaceArray))),
        set(fld(this, f_basicColorArray), l_basicColorArray),
        set(fld(this, f_dxArray), l_dxArray),
        set(fld(this, f_dyArray), l_dyArray),
        set(fld(this, f_y), l_y),
        set(fld(this, f_widthP), l_width),
        do(send(this, jm_reset, []))]).

    
jmethod('JcTitleAnimation', i, jm_nextFrame, [],
    [nop,
        local(l_currentTime, send(fld(this, f_systemWrapper), jm_currentTimeMillis, [])),
        local(l_totalTimeElapsed, bin(l, sub, l_currentTime, fld(this, f_lastFrameStartTime))),
        local(l_indexedAnimationBehavior, send(this, jm_getAnimationBehavior, [])),
        if(cmp(gt, l_totalTimeElapsed, fld(l_indexedAnimationBehavior, f_frameDelayTime)), [
            do(send(this, jm_previousFrame, [])),
            set(fld(this, f_lastFrameStartTime), l_currentTime)], []),
        if(eq(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getFrame, []), 0), [
            do(pre(fld(l_indexedAnimationBehavior, f_loopIndex), i, 1))], [])]).

    
jmethod('JcTitleAnimation', i, jm_isComplete, [],
    [nop,
        local(l_indexedAnimationBehavior, send(this, jm_getAnimationBehavior, [])),
        if(or(or(eq(fld(l_indexedAnimationBehavior, f_loopTotal), neg(i, 1)), cmp(lt, fld(l_indexedAnimationBehavior, f_loopIndex), fld(l_indexedAnimationBehavior, f_loopTotal))), ne(send(this, jm_getFrame, []), 0)), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcTitleAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcTitleAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcTitleAnimation', i, jm_getSize, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getSize, []))]).

    
jmethod('JcTitleAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(idx(fld(this, f_animationInterfaceArray), 0), jm_getFrame, []))]).

    
jmethod('JcTitleAnimation', i, jm_setFrame, [l_frame],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_sizeP)), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_setFrame, [l_frame]))])]).

    
jmethod('JcTitleAnimation', i, jm_setLastFrame, [],
    [nop,
        do(send(this, jm_setFrame, [bin(i, sub, send(this, jm_getSize, []), 1)]))]).

    
jmethod('JcTitleAnimation', i, jm_reset, [],
    [nop,
        do(send(this, jm_setLastFrame, [])),
        local(l_indexedAnimationBehavior, send(this, jm_getAnimationBehavior, [])),
        do(send(l_indexedAnimationBehavior, jm_reset, []))]).

    
jmethod('JcTitleAnimation', i, jm_previousFrame, [],
    [nop,
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_sizeP)), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_previousFrame, []))])]).

    
jmethod('JcTitleAnimation', i, jm_paintFrameXY, [l_graphics, l_frame, l_x, l_y],
    [nop,
        do(send(this, jm_setFrame, [l_frame])),
        do(send(this, jm_paintXY, [l_graphics, l_x, l_y]))]).

    
jmethod('JcTitleAnimation', i, jm_paintXY, [l_graphics, l_ax, l_ay],
    [nop,
        local(l_x, 0),
        if(ne(fld(this, f_widthP), sf('JcInteger', 'MIN_VALUE')), [
            set(l_x, bin(i, div, bin(i, sub, send(fld(this, f_displayInfoSingleton), jm_getLastWidth, []), fld(this, f_widthP)), 2))], []),
        local(l_deltaX, 0),
        local(l_deltaY, 0),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_sizeP)), [do(pre(l_index, i, 1))], [
            set(l_deltaX, bin(i, add, idx(fld(this, f_dxArray), l_index), l_x)),
            set(l_deltaY, bin(i, add, idx(fld(this, f_dyArray), l_index), fld(this, f_y))),
            if(ne(idx(fld(this, f_basicColorArray), l_index), fld(this, f_CLEAR_COLOR)), [
                do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, idx(fld(this, f_basicColorArray), l_index)]))], []),
            do(send(idx(fld(this, f_animationInterfaceArray), l_index), jm_paintXY, [l_graphics, l_deltaX, l_deltaY]))])]).

