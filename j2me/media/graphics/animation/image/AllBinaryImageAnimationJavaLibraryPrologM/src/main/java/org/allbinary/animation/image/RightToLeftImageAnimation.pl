% Generated Code Do Not Modify

jclass('JcRightToLeftImageAnimation', 'JcImageSegmentAnimation', [], [f_startWidth = 0, f_currentWidth = 0, f_anchor_RightToLeftImageAnimation = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcRightToLeftImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageSegmentAnimation', jclinit, []))]).

    
jmethod('JcRightToLeftImageAnimation', s, jnew, [l_image, l_animationBehavior],
    [ret(alloc('JcRightToLeftImageAnimation', jinit_JcRightToLeftImageAnimation, [l_image, l_animationBehavior], false))]).

jmethod('JcRightToLeftImageAnimation', i, jinit_JcRightToLeftImageAnimation, [l_image, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageSegmentAnimation', jinit_JcImageSegmentAnimation, [l_image, scall('JcPrimitiveIntUtil', jm_getArrayInstance, []), l_animationBehavior])),
        set(fld(this, f_anchor_RightToLeftImageAnimation), sf('JcAnchor', 'TOP_LEFT')),
        do(send(this, jm_setFrame, [bin(i, sub, send(this, jm_getSize, []), 1)]))]).

    
jmethod('JcRightToLeftImageAnimation', i, jm_nextFrame, [],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_previousFrame, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcRightToLeftImageAnimation', i, jm_previousFrame, [],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_nextFrame, [])),
        do(send(this, jm_update, []))]).

    
jmethod('JcRightToLeftImageAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcImageSegmentAnimation', jm_setFrame, [l_index])),
        do(send(this, jm_update, []))]).

    
jmethod('JcRightToLeftImageAnimation', i, jm_update, [],
    [nop,
        set(fld(this, f_startWidth), bin(i, div, bin(i, mul, send(this, jm_getDrawWidth, []), send(this, jm_getFrame, [])), send(this, jm_getSize, []))),
        set(fld(this, f_currentWidth), bin(i, sub, send(this, jm_getDrawWidth, []), fld(this, f_startWidth)))]).

    
jmethod('JcRightToLeftImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageSegmentAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(l_graphics, jm_drawRegion, [send(this, jm_getImage, []), fld(this, f_startWidth), send(this, jm_getStartY, []), fld(this, f_currentWidth), send(this, jm_getDrawHeight, []), sf('JcSprite', 'TRANS_NONE'), bin(i, add, l_x, fld(this, f_startWidth)), l_y, fld(this, f_anchor_RightToLeftImageAnimation)]))]).

