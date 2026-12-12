% Generated Code Do Not Modify

jclass('JcImageArrayRotationAnimation', 'JcImageArrayBaseRotationAnimation', [], [f_expectedTotalFrames = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageArrayRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcImageArrayBaseRotationAnimation', jclinit, []))]).

    
jmethod('JcImageArrayRotationAnimation', s, jm_createAnimation, [l_anyType, l_animationBehavior],
    [nop,
        local(l_imageRotationAnimationInfo, l_anyType),
        ret(new('JcImageArrayRotationAnimation', [send(l_imageRotationAnimationInfo, jm_getImageArray, []), send(l_imageRotationAnimationInfo, jm_getAngleInfoP, []), send(l_imageRotationAnimationInfo, jm_getTotalAngle, []), l_animationBehavior]))]).

    
jmethod('JcImageArrayRotationAnimation', s, jnew, [l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior],
    [ret(alloc('JcImageArrayRotationAnimation', jinit_JcImageArrayRotationAnimation, [l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior], false))]).

jmethod('JcImageArrayRotationAnimation', i, jinit_JcImageArrayRotationAnimation, [l_imageArray, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        do(nv(this, 'JcImageArrayBaseRotationAnimation', jinit_JcImageArrayBaseRotationAnimation, [l_imageArray, l_angleInfo, l_animationBehavior])),
        do(send(this, jm_initImageArray, [l_imageArray, l_angleInfo, l_totalAngle]))]).

    
jmethod('JcImageArrayRotationAnimation', i, jm_initImageArray, [l_imageArray, l_angleInfo, l_totalAngle],
    [nop,
        set(fld(this, f_expectedTotalFrames), bin(i, div, l_totalAngle, conv(i, send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getAngleIncrement, [])))),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [0])),
        if(ne(fld(this, f_expectedTotalFrames), send(this, jm_getSize, [])), [
            throw(new('JcException', ["Wrong Number of Frames"]))], [])]).

    
jmethod('JcImageArrayRotationAnimation', i, jm_setImageArray, [l_imageArray],
    [nop,
        do(sup(this, 'JcImageArrayBaseRotationAnimation', jm_setImageArray, [l_imageArray])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [0]))]).

