% Generated Code Do Not Modify

jclass('JcAdjustedLeftToRightImageAnimation', 'JcLeftToRightImageAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAdjustedLeftToRightImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcLeftToRightImageAnimation', jclinit, []))]).

    
jmethod('JcAdjustedLeftToRightImageAnimation', s, jnew, [l_image, l_sequenceArray, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedLeftToRightImageAnimation', jinit_JcAdjustedLeftToRightImageAnimation, [l_image, l_sequenceArray, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedLeftToRightImageAnimation', i, jinit_JcAdjustedLeftToRightImageAnimation, [l_image, l_sequenceArray, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcLeftToRightImageAnimation', jinit_JcLeftToRightImageAnimation, [l_image, l_sequenceArray, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAdjustedLeftToRightImageAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedLeftToRightImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcLeftToRightImageAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcLeftToRightImageAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

