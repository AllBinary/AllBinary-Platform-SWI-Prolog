% Generated Code Do Not Modify

jclass('JcHackRotationSpriteIndexedAnimation', 'JcRotationAnimation', [], [f_sprite = null, f_image = null], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcHackRotationSpriteIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcRotationAnimation', jclinit, []))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', s, jnew, [l_sprite, l_image, l_angleInfo, l_animationBehavior],
    [ret(alloc('JcHackRotationSpriteIndexedAnimation', jinit_JcHackRotationSpriteIndexedAnimation, [l_sprite, l_image, l_angleInfo, l_animationBehavior], false))]).

jmethod('JcHackRotationSpriteIndexedAnimation', i, jinit_JcHackRotationSpriteIndexedAnimation, [l_sprite, l_image, l_angleInfo, l_animationBehavior],
    [nop,
        do(nv(this, 'JcRotationAnimation', jinit_JcRotationAnimation, [l_angleInfo, scall('JcCircularIndexUtil', jm_createInstance, [bin(i, div, 360, conv(i, send(send(l_angleInfo, jm_getAngleIncrementInfo, []), jm_getAngleIncrement, [])))]), l_animationBehavior])),
        set(fld(this, f_sprite), l_sprite),
        set(fld(this, f_image), l_image)]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_getAnimationSize, [],
    [nop,
        ret(send(this, jm_getSize, []))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_paintFrame, [l_g, l_frame, l_x, l_y],
    [nop,
        do(send(this, jm_setFrame, [l_frame])),
        do(send(this, jm_paintXY, [l_g, l_x, l_y]))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_paintXY, [l_g, l_x, l_y],
    [nop,
        do(send(fld(this, f_sprite), jm_setPosition, [l_x, l_y])),
        do(send(this, jm_paint, [l_g]))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_paint, [l_g],
    [nop,
        do(send(fld(this, f_sprite), jm_paint, [l_g]))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_nextRotation, [],
    [nop,
        do(send(fld(this, f_sprite), jm_nextFrame, []))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_previousRotation, [],
    [nop,
        do(send(fld(this, f_sprite), jm_prevFrame, []))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_getSize, [],
    [nop,
        ret(send(fld(this, f_sprite), jm_getRawFrameCount, []))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_setFrame, [l_frame],
    [nop,
        do(send(fld(this, f_sprite), jm_setFrame, [l_frame]))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_getFrame, [],
    [nop,
        ret(send(fld(this, f_sprite), jm_getFrame, []))]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_setSequence, [l_sequence],
    [nop]).

    
jmethod('JcHackRotationSpriteIndexedAnimation', i, jm_getSequence, [],
    [nop,
        ret(scall('JcPrimitiveIntUtil', jm_getArrayInstance, []))]).

