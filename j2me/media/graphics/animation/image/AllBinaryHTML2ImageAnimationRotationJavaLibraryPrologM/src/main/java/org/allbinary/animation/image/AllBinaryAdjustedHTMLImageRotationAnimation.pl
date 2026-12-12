% Generated Code Do Not Modify

jclass('JcAllBinaryAdjustedHTMLImageRotationAnimation', 'JcAllBinaryHTMLImageRotationAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryHTMLImageRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAllBinaryAdjustedHTMLImageRotationAnimation', jinit_JcAllBinaryAdjustedHTMLImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jinit_JcAllBinaryAdjustedHTMLImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcAllBinaryHTMLImageRotationAnimation', jinit_JcAllBinaryHTMLImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

    
jmethod('JcAllBinaryAdjustedHTMLImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryHTMLImageRotationAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcAllBinaryHTMLImageRotationAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

