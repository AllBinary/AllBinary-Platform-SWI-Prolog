% Generated Code Do Not Modify

jclass('JcImageBaseRotationAnimation', 'JcRotationAnimation', [], [f_image = null, f_anchor = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcImageBaseRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcImageBaseRotationAnimation', s, jnew, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [ret(alloc('JcImageBaseRotationAnimation', jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior], false))]).

jmethod('JcImageBaseRotationAnimation', i, jinit_JcImageBaseRotationAnimation, [l_image, l_angleInfo, l_totalAngle, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [l_angleInfo, scall('JcCircularIndexUtil', jm_createInstance, [bin(i, div, l_totalAngle, send(send(l_angleInfo, jm_getAngleIncrementInfo, []), jm_getAngleIncrement, []))]), l_animationBehavior])),
        set(fld(this, f_anchor), sf('JcAnchor', 'TOP_LEFT')),
        set(fld(this, f_image), l_image)]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        do(send(l_graphics, jm_drawImage, [fld(this, f_image), l_x, l_y, fld(this, f_anchor)]))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_getImage, [],
    [nop,
        ret(fld(this, f_image))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_getWidth, [],
    [nop,
        ret(send(fld(this, f_image), jm_getWidth, []))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_getHeight, [],
    [nop,
        ret(send(fld(this, f_image), jm_getHeight, []))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_close, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

    
jmethod('JcImageBaseRotationAnimation', i, jm_finalize, [],
    [nop,
        do(send(scall('JcDisposalUtil', jm_getInstance, []), jm_disposeImage, [fld(this, f_image)]))]).

