% Generated Code Do Not Modify

jclass('JcAdjustedImageArrayRotationAnimation', 'JcImageArrayRotationAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAdjustedImageArrayRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageArrayRotationAnimation', jclinit, []))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', s, jm_createAdjustedImageArrayRotationAnimationInfo, [l_anyType, l_animationBehavior],
    [nop,
        local(l_imageRotationAnimationInfo, l_anyType),
        ret(new('JcAdjustedImageArrayRotationAnimation', [send(l_imageRotationAnimationInfo, jm_getImageArray, []), send(l_imageRotationAnimationInfo, jm_getAngleInfoP, []), send(l_imageRotationAnimationInfo, jm_getTotalAngle, []), send(l_imageRotationAnimationInfo, jm_getDx, []), send(l_imageRotationAnimationInfo, jm_getDy, []), l_animationBehavior]))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', s, jm_createAnimation, [l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        ret(new('JcAdjustedImageArrayRotationAnimation', [l_imageArray, l_angleInfo, l_totalAngle, neg(i, bin(i, shr, send(idx(l_imageArray, 0), jm_getWidth, []), 2)), neg(i, bin(i, shr, send(idx(l_imageArray, 0), jm_getHeight, []), 2)), l_animationBehavior]))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', s, jnew, [l_imageArray, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedImageArrayRotationAnimation', jinit_JcAdjustedImageArrayRotationAnimation, [l_imageArray, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedImageArrayRotationAnimation', i, jinit_JcAdjustedImageArrayRotationAnimation, [l_imageArray, l_angleInfo, l_totalAngle, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageArrayRotationAnimation', jinit_JcImageArrayRotationAnimation, [l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior])),
        do(send(this, jm_init, [l_dx, l_dy]))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', i, jm_init, [l_dx, l_dy],
    [nop,
        do(send(this, jm_setDx, [l_dx])),
        do(send(this, jm_setDy, [l_dy]))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(sup(this, 'JcImageArrayRotationAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedImageArrayRotationAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

