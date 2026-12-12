% Generated Code Do Not Modify

jclass('JcTweenedImageAnimation', 'JcIndexedAnimation', [], [f_image = null, f_dx = 0, f_dy = 0, f_totalFrames = 0, f_circularIndexUtil = null, f_anchor = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcTweenedImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcTweenedImageAnimation', s, jnew, [l_image, l_dx, l_dy, l_totalFrames, l_animationBehavior],
    [ret(alloc('JcTweenedImageAnimation', jinit_JcTweenedImageAnimation, [l_image, l_dx, l_dy, l_totalFrames, l_animationBehavior], false))]).

jmethod('JcTweenedImageAnimation', i, jinit_JcTweenedImageAnimation, [l_image, l_dx, l_dy, l_totalFrames, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_image), l_image),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy),
        set(fld(this, f_totalFrames), l_totalFrames),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [fld(this, f_totalFrames)]))]).

    
jmethod('JcTweenedImageAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcTweenedImageAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcTweenedImageAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_previous, []))]).

    
jmethod('JcTweenedImageAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index]))]).

    
jmethod('JcTweenedImageAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getIndex, []))]).

    
jmethod('JcTweenedImageAnimation', i, jm_getSize, [],
    [nop,
        ret(fld(this, f_totalFrames))]).

    
jmethod('JcTweenedImageAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcTweenedImageAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcTweenedImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        local(l_frame, send(this, jm_getFrame, [])),
        local(l_currentX, bin(i, mul, fld(this, f_dx), l_frame)),
        local(l_currentY, bin(i, mul, fld(this, f_dy), l_frame)),
        do(send(l_graphics, jm_drawImage, [fld(this, f_image), bin(i, add, l_x, l_currentX), bin(i, add, l_y, l_currentY), fld(this, f_anchor)]))]).

    
jmethod('JcTweenedImageAnimation', i, jm_close, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

    
jmethod('JcTweenedImageAnimation', i, jm_finalize, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

