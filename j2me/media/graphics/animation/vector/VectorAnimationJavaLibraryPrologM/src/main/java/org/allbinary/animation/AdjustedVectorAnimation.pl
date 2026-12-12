% Generated Code Do Not Modify

jclass('JcAdjustedVectorAnimation', 'JcVectorAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation', class).

jmethod('JcAdjustedVectorAnimation', s, jclinit, [],
    [nop,
        do(scall('JcVectorAnimation', jclinit, []))]).

    
jmethod('JcAdjustedVectorAnimation', s, jnew, [l_currentPoints, l_basicColor, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedVectorAnimation', jinit_JcAdjustedVectorAnimation, [l_currentPoints, l_basicColor, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedVectorAnimation', i, jinit_JcAdjustedVectorAnimation, [l_currentPoints, l_basicColor, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcVectorAnimation', jinit_JcVectorAnimation, [l_currentPoints, l_basicColor, l_animationBehavior])),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedVectorAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcVectorAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcVectorAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

