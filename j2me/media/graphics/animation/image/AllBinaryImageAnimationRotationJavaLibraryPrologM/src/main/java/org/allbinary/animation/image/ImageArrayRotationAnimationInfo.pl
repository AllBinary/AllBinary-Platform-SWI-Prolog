% Generated Code Do Not Modify

jclass('JcImageArrayRotationAnimationInfo', 'JObject', [], [f_imageArray = null, f_angleIncrement = 0, f_totalAngle = 0, f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayRotationAnimationInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcImageArrayRotationAnimationInfo', s, jnew, [l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy],
    [ret(alloc('JcImageArrayRotationAnimationInfo', jinit_JcImageArrayRotationAnimationInfo, [l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy], false))]).

jmethod('JcImageArrayRotationAnimationInfo', i, jinit_JcImageArrayRotationAnimationInfo, [l_imageArray, l_angleIncrement, l_totalAngle, l_dx, l_dy],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_imageArray), l_imageArray),
        set(fld(this, f_angleIncrement), l_angleIncrement),
        set(fld(this, f_totalAngle), l_totalAngle),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_setImageArray, [l_imageArray],
    [nop,
        set(fld(this, f_imageArray), l_imageArray)]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_getImageArray, [],
    [nop,
        ret(fld(this, f_imageArray))]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_getAngleInfoP, [],
    [nop,
        ret(scall('JcAngleInfo', jm_getInstance, [conv(s, fld(this, f_angleIncrement))]))]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_setTotalAngle, [l_totalAngle],
    [nop,
        set(fld(this, f_totalAngle), l_totalAngle)]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_getTotalAngle, [],
    [nop,
        ret(fld(this, f_totalAngle))]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcImageArrayRotationAnimationInfo', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

