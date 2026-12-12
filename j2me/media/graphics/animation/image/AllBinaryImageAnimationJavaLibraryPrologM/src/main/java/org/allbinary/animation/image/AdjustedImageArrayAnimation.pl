% Generated Code Do Not Modify

jclass('JcAdjustedImageArrayAnimation', 'JcImageArrayAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAdjustedImageArrayAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageArrayAnimation', jclinit, []))]).

    
jmethod('JcAdjustedImageArrayAnimation', s, jnew, [l_imageArray, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedImageArrayAnimation', jinit_JcAdjustedImageArrayAnimation, [l_imageArray, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedImageArrayAnimation', i, jinit_JcAdjustedImageArrayAnimation, [l_imageArray, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageArrayAnimation', jinit_JcImageArrayAnimation, [l_imageArray, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAdjustedImageArrayAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        do(send(this, jm_setDx, [l_dx])),
        do(send(this, jm_setDy, [l_dy]))]).

    
jmethod('JcAdjustedImageArrayAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageArrayAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcImageArrayAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

    
jmethod('JcAdjustedImageArrayAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAdjustedImageArrayAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAdjustedImageArrayAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedImageArrayAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

