% Generated Code Do Not Modify

jclass('JcBottomToTopImageAnimation', 'JcImageSegmentAnimation', [], [f_startHeight = 0, f_currentHeight = 0, f_anchor_BottomToTopImageAnimation = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcBottomToTopImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageSegmentAnimation', jclinit, []))]).

    
jmethod('JcBottomToTopImageAnimation', s, jnew, [l_image, l_animationBehavior],
    [ret(alloc('JcBottomToTopImageAnimation', jinit_JcBottomToTopImageAnimation, [l_image, l_animationBehavior], false))]).

jmethod('JcBottomToTopImageAnimation', i, jinit_JcBottomToTopImageAnimation, [l_image, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageSegmentAnimation', jinit_JcImageSegmentAnimation, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_animationBehavior])),
        set(fld(this, f_anchor_BottomToTopImageAnimation), sf('JcAnchor', 'TOP_LEFT')),
        do(send(this, jm_setFrame, [bin(i, sub, send(this, jm_getSize, []), 1)]))]).

    
jmethod('JcBottomToTopImageAnimation', i, jm_nextFrame, [],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_previousFrame, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcBottomToTopImageAnimation', i, jm_previousFrame, [],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_nextFrame, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcBottomToTopImageAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_setFrame, [l_index])),
        do(send(this, jm_update, []))]).

    
jmethod('JcBottomToTopImageAnimation', i, jm_update, [],
    [nop,
        set(fld(this, f_startHeight), bin(i, div, bin(i, mul, send(this, jm_getDrawHeight, []), send(this, jm_getFrame, [])), send(this, jm_getSize, []))),
        set(fld(this, f_currentHeight), bin(i, sub, send(this, jm_getDrawHeight, []), fld(this, f_startHeight)))]).

    
jmethod('JcBottomToTopImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageSegmentAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawRegion, [send(this, jm_getImage, []), send(this, jm_getStartX, []), fld(this, f_startHeight), send(this, jm_getDrawWidth, []), fld(this, f_currentHeight), sf('JcSprite', 'TRANS_NONE'), l_x, bin(i, add, l_y, fld(this, f_startHeight)), fld(this, f_anchor_BottomToTopImageAnimation)]))]).

