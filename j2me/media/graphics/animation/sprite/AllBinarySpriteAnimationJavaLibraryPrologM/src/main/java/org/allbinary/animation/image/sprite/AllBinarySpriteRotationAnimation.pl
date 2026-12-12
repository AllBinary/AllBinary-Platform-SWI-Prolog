% Generated Code Do Not Modify

jclass('JcAllBinarySpriteRotationAnimation', 'JcHackRotationSpriteIndexedAnimation', [], [], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcAllBinarySpriteRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcHackRotationSpriteIndexedAnimation', jclinit, []))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', s, jnew, [l_sprite, l_image, l_animationBehavior],
    [ret(alloc('JcAllBinarySpriteRotationAnimation', jinit_JcAllBinarySpriteRotationAnimation, [l_sprite, l_image, l_animationBehavior], false))]).

jmethod('JcAllBinarySpriteRotationAnimation', i, jinit_JcAllBinarySpriteRotationAnimation, [l_sprite, l_image, l_animationBehavior],
    [nop,
        do(nv(this, 'JcHackRotationSpriteIndexedAnimation', jinit_JcHackRotationSpriteIndexedAnimation, [l_sprite, l_image, scall('JcAngleInfo', jm_getInstance, [conv(s, bin(i, div, conv(i, fld(scall('JcAngleFactory', jm_getInstance, []), f_TOTAL_ANGLE)), send(l_sprite, jm_getRawFrameCount, [])))]), l_animationBehavior])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(fld(this, f_sprite), jm_getFrame, [])]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_nextRotation, [],
    [nop,
        do(send(fld(this, f_sprite), jm_nextFrame, [])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(fld(this, f_sprite), jm_getFrame, [])]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_previousRotation, [],
    [nop,
        do(send(fld(this, f_sprite), jm_prevFrame, [])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(fld(this, f_sprite), jm_getFrame, [])]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_setFrameByDirection, [l_direction],
    [nop,
        local(l_angle, send(fld(this, f_directionUtil), jm_getFrameAngle, [l_direction])),
        do(send(this, jm_adjustFrameToAngle, [l_angle]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_setFrameToAngle, [l_angle],
    [nop,
        do(send(this, jm_adjustFrameToAngle, [l_angle]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_setFrame, [l_index],
    [nop,
        do(send(fld(this, f_sprite), jm_setFrame, [l_index])),
        do(send(fld(this, f_angleInfo), jm_adjustAngle, [send(this, jm_getFrame, [])]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_adjustFrameToAngle, [l_angle],
    [nop,
        do(send(this, jm_adjustFrame, [send(l_angle, jm_getValue, [])]))]).

    
jmethod('JcAllBinarySpriteRotationAnimation', i, jm_adjustFrame, [l_angle],
    [nop,
        do(send(this, jm_setFrame, [send(fld(this, f_frameUtil), jm_getFrameForAngle, [l_angle, conv(i, send(send(fld(this, f_angleInfo), jm_getAngleIncrementInfo, []), jm_getAngleIncrement, []))])]))]).

