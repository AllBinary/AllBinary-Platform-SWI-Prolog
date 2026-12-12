% Generated Code Do Not Modify

jclass('JcImageSegmentAnimation', 'JcImageAnimation', [], [f_startX = 0, f_startY = 0, f_drawWidth = 0, f_drawHeight = 0, f_circularIndexUtil = null, f_sequenceArray = null], [], 'org.allbinary.animation.image', class).

jmethod('JcImageSegmentAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageAnimation', jclinit, []))]).

    
jmethod('JcImageSegmentAnimation', s, jnew, [l_image, l_sequenceArray, l_animationBehavior],
    [ret(alloc('JcImageSegmentAnimation', jinit_JcImageSegmentAnimation, [l_image, l_sequenceArray, l_animationBehavior], false))]).

jmethod('JcImageSegmentAnimation', i, jinit_JcImageSegmentAnimation, [l_image, l_sequenceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageAnimation', jinit_JcImageAnimation, [l_image, l_animationBehavior])),
        set(fld(this, f_startX), 0),
        set(fld(this, f_startY), 0),
        set(fld(this, f_drawWidth), send(send(this, jm_getImage, []), jm_getWidth, [])),
        set(fld(this, f_drawHeight), send(send(this, jm_getImage, []), jm_getHeight, [])),
        set(fld(this, f_circularIndexUtil), scall('JcCircularIndexUtil', jm_createInstance, [fld(this, f_drawHeight)])),
        set(fld(this, f_sequenceArray), l_sequenceArray)]).

    
jmethod('JcImageSegmentAnimation', i, jm_nextFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_next, []))]).

    
jmethod('JcImageSegmentAnimation', i, jm_previousFrame, [],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_previous, []))]).

    
jmethod('JcImageSegmentAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_circularIndexUtil), jm_setIndex, [l_index]))]).

    
jmethod('JcImageSegmentAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getIndex, []))]).

    
jmethod('JcImageSegmentAnimation', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_circularIndexUtil), jm_getSize, []))]).

    
jmethod('JcImageSegmentAnimation', i, jm_setSequence, [l_sequenceArray],
    [nop,
        set(fld(this, f_sequenceArray), l_sequenceArray)]).

    
jmethod('JcImageSegmentAnimation', i, jm_getSequence, [],
    [nop,
        ret(fld(this, f_sequenceArray))]).

    
jmethod('JcImageSegmentAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], [])]).

    
jmethod('JcImageSegmentAnimation', i, jm_getStartX, [],
    [nop,
        ret(fld(this, f_startX))]).

    
jmethod('JcImageSegmentAnimation', i, jm_setStartX, [l_startX],
    [nop,
        set(fld(this, f_startX), l_startX)]).

    
jmethod('JcImageSegmentAnimation', i, jm_getStartY, [],
    [nop,
        ret(fld(this, f_startY))]).

    
jmethod('JcImageSegmentAnimation', i, jm_setStartY, [l_startY],
    [nop,
        set(fld(this, f_startY), l_startY)]).

    
jmethod('JcImageSegmentAnimation', i, jm_getDrawWidth, [],
    [nop,
        ret(fld(this, f_drawWidth))]).

    
jmethod('JcImageSegmentAnimation', i, jm_setDrawWidth, [l_drawWidth],
    [nop,
        set(fld(this, f_drawWidth), l_drawWidth)]).

    
jmethod('JcImageSegmentAnimation', i, jm_getDrawHeight, [],
    [nop,
        ret(fld(this, f_drawHeight))]).

    
jmethod('JcImageSegmentAnimation', i, jm_setDrawHeight, [l_drawHeight],
    [nop,
        set(fld(this, f_drawHeight), l_drawHeight)]).

