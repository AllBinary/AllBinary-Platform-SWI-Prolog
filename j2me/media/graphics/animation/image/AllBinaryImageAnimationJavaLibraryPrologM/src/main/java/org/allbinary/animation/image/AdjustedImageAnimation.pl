% Generated Code Do Not Modify

jclass('JcAdjustedImageAnimation', 'JcImageAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAdjustedImageAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageAnimation', jclinit, []))]).

    
jmethod('JcAdjustedImageAnimation', s, jnew, [l_image, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedImageAnimation', jinit_JcAdjustedImageAnimation, [l_image, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedImageAnimation', i, jinit_JcAdjustedImageAnimation, [l_image, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageAnimation', jinit_JcImageAnimation, [l_image, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAdjustedImageAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        do(send(this, jm_setDx, [l_dx])),
        do(send(this, jm_setDy, [l_dy]))]).

    
jmethod('JcAdjustedImageAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcImageAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

    
jmethod('JcAdjustedImageAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAdjustedImageAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAdjustedImageAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedImageAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

