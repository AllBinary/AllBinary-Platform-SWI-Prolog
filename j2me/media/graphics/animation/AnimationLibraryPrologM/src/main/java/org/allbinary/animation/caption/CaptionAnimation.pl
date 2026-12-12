% Generated Code Do Not Modify

jclass('JcCaptionAnimation', 'JcAnimation', [], [f_animationInterface = null, f_overlayAnimationInterface = null, f_captionDx = 0, f_captionDy = 0, f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.caption', class).

jmethod('JcCaptionAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAnimation', jclinit, []))]).

    
jmethod('JcCaptionAnimation', s, jnew, [l_animationInterface, l_overlayAnimationInterface, l_captionDx, l_captionDy, l_dx, l_dy],
    [ret(alloc('JcCaptionAnimation', jinit_JcCaptionAnimation, [l_animationInterface, l_overlayAnimationInterface, l_captionDx, l_captionDy, l_dx, l_dy], false))]).

jmethod('JcCaptionAnimation', i, jinit_JcCaptionAnimation, [l_animationInterface, l_overlayAnimationInterface, l_captionDx, l_captionDy, l_dx, l_dy],
    [nop,
        do(nv(this, 'JcAnimation', jinit_JcAnimation, [])),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_overlayAnimationInterface), l_overlayAnimationInterface),
        set(fld(this, f_captionDx), l_captionDx),
        set(fld(this, f_captionDy), l_captionDy),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcCaptionAnimation', i, jm_nextFrame, [],
    [nop]).

    
jmethod('JcCaptionAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_captionDx)), bin(i, add, l_y, fld(this, f_captionDy))])),
        do(send(fld(this, f_overlayAnimationInterface), jm_paintXY, [l_graphics, bin(i, add, bin(i, add, l_x, fld(this, f_captionDx)), fld(this, f_dx)), bin(i, add, bin(i, add, l_y, fld(this, f_captionDy)), fld(this, f_dy))]))]).

    
jmethod('JcCaptionAnimation', i, jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAnimation', jm_paintThreedXYZ, [l_graphics, l_x, l_y, l_z]))], []),
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, bin(i, add, l_x, fld(this, f_captionDx)), bin(i, add, l_y, fld(this, f_captionDy)), l_z])),
        do(send(fld(this, f_overlayAnimationInterface), jm_paintThreedXYZ, [l_graphics, bin(i, add, bin(i, add, l_x, fld(this, f_captionDx)), fld(this, f_dx)), bin(i, add, bin(i, add, l_y, fld(this, f_captionDy)), fld(this, f_dy)), l_z]))]).

