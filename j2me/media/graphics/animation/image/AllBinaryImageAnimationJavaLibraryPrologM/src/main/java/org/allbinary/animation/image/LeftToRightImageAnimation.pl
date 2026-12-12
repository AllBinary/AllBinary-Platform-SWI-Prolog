% Generated Code Do Not Modify

jclass('JcLeftToRightImageAnimation', 'JcImageSegmentAnimation', [], [f_currentWidth = 0, f_anchor_LeftToRightImageAnimation = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcLeftToRightImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageSegmentAnimation', jclinit, []))]).

    
jmethod('JcLeftToRightImageAnimation', s, jnew, [l_image, l_sequenceArray, l_animationBehavior],
    [ret(alloc('JcLeftToRightImageAnimation', jinit_JcLeftToRightImageAnimation, [l_image, l_sequenceArray, l_animationBehavior], false))]).

jmethod('JcLeftToRightImageAnimation', i, jinit_JcLeftToRightImageAnimation, [l_image, l_sequenceArray, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageSegmentAnimation', jinit_JcImageSegmentAnimation, [l_image, l_sequenceArray, l_animationBehavior])),
        set(fld(this, f_anchor_LeftToRightImageAnimation), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_currentWidth), 0),
        if(eq(idx(send(this, jm_getSequence, []), 0), neg(i, 1)), [
            do(send(this, jm_setFrame, [bin(i, sub, send(this, jm_getSize, []), 1)]))], [])]).

    
jmethod('JcLeftToRightImageAnimation', i, jm_nextFrame, [],
    [nop,
        if(eq(idx(send(this, jm_getSequence, []), 0), neg(i, 1)), [
            do(sup(this, 'JcImageSegmentAnimation', jm_previousFrame, []))], [
            do(sup(this, 'JcImageSegmentAnimation', jm_nextFrame, []))]),
        do(send(this, jm_update, []))]).

    
jmethod('JcLeftToRightImageAnimation', i, jm_previousFrame, [],
    [nop,
        if(eq(idx(send(this, jm_getSequence, []), 0), neg(i, 1)), [
            do(sup(this, 'JcImageSegmentAnimation', jm_nextFrame, []))], [
            do(sup(this, 'JcImageSegmentAnimation', jm_previousFrame, []))]),
        do(send(this, jm_update, []))]).

    
jmethod('JcLeftToRightImageAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_setFrame, [l_index])),
        do(send(this, jm_update, []))]).

    
jmethod('JcLeftToRightImageAnimation', i, jm_update, [],
    [nop,
        set(fld(this, f_currentWidth), bin(i, div, bin(i, mul, send(this, jm_getDrawWidth, []), send(this, jm_getFrame, [])), send(this, jm_getSize, [])))]).

    
jmethod('JcLeftToRightImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageSegmentAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawRegion, [send(this, jm_getImage, []), send(this, jm_getStartX, []), send(this, jm_getStartY, []), fld(this, f_currentWidth), send(this, jm_getDrawHeight, []), sf('JcSprite', 'TRANS_NONE'), l_x, l_y, fld(this, f_anchor_LeftToRightImageAnimation)]))]).

