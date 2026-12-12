% Generated Code Do Not Modify

jclass('JcAdjustedRightToLeftImageAnimation', 'JcRightToLeftImageAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAdjustedRightToLeftImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRightToLeftImageAnimation', jclinit, []))]).

    
jmethod('JcAdjustedRightToLeftImageAnimation', s, jnew, [l_image, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedRightToLeftImageAnimation', jinit_JcAdjustedRightToLeftImageAnimation, [l_image, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedRightToLeftImageAnimation', i, jinit_JcAdjustedRightToLeftImageAnimation, [l_image, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRightToLeftImageAnimation', jinit_JcRightToLeftImageAnimation, [l_image, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAdjustedRightToLeftImageAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedRightToLeftImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcRightToLeftImageAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcRightToLeftImageAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

