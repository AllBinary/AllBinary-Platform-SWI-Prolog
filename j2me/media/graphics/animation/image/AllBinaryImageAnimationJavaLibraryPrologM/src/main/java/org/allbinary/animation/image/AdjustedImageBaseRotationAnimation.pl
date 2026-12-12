% Generated Code Do Not Modify

jclass('JcAdjustedImageBaseRotationAnimation', 'JcImageBaseRotationAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAdjustedImageBaseRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcAdjustedImageBaseRotationAnimation', s, jnew, [l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedImageBaseRotationAnimation', jinit_JcAdjustedImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedImageBaseRotationAnimation', i, jinit_JcAdjustedImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageBaseRotationAnimation', jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAdjustedImageBaseRotationAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedImageBaseRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcImageBaseRotationAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcImageBaseRotationAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

