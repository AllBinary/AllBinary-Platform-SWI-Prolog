% Generated Code Do Not Modify

jclass('JcAllBinaryAdjustedJ2SEImageRotationAnimation', 'JcAllBinaryJ2SEImageRotationAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryJ2SEImageRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAllBinaryAdjustedJ2SEImageRotationAnimation', jinit_JcAllBinaryAdjustedJ2SEImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jinit_JcAllBinaryAdjustedJ2SEImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcAllBinaryJ2SEImageRotationAnimation', jinit_JcAllBinaryJ2SEImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

    
jmethod('JcAllBinaryAdjustedJ2SEImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryJ2SEImageRotationAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcAllBinaryJ2SEImageRotationAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

