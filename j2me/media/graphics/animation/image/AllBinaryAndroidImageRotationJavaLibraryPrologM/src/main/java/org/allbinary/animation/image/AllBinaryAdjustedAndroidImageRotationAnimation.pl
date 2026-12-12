% Generated Code Do Not Modify

jclass('JcAllBinaryAdjustedAndroidImageRotationAnimation', 'JcAllBinaryFlickerAndroidImageRotationAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryFlickerAndroidImageRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', s, jnew, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAllBinaryAdjustedAndroidImageRotationAnimation', jinit_JcAllBinaryAdjustedAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jinit_JcAllBinaryAdjustedAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcAllBinaryFlickerAndroidImageRotationAnimation', jinit_JcAllBinaryFlickerAndroidImageRotationAnimation, [l_originalImage, l_image, l_angleInfo, l_totalAngle, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

    
jmethod('JcAllBinaryAdjustedAndroidImageRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(sup(this, 'JcAllBinaryFlickerAndroidImageRotationAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

