% Generated Code Do Not Modify

jclass('JcAllBinaryAdjustedSpriteRotationAnimation', 'JcAllBinarySpriteRotationAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcAllBinaryAdjustedSpriteRotationAnimation', s, jclinit, [],
    [nop,
        do(scall('JcAllBinarySpriteRotationAnimation', jclinit, []))]).

    
jmethod('JcAllBinaryAdjustedSpriteRotationAnimation', s, jnew, [l_sprite, l_image, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAllBinaryAdjustedSpriteRotationAnimation', jinit_JcAllBinaryAdjustedSpriteRotationAnimation, [l_sprite, l_image, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAllBinaryAdjustedSpriteRotationAnimation', i, jinit_JcAllBinaryAdjustedSpriteRotationAnimation, [l_sprite, l_image, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcAllBinarySpriteRotationAnimation', jinit_JcAllBinarySpriteRotationAnimation, [l_sprite, l_image, l_animationBehavior])),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAllBinaryAdjustedSpriteRotationAnimation', i, jm_paintXY, [l_g, l_x, l_y],
    [nop,
        do(send(fld(this, f_sprite), jm_setPosition, [bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))])),
        do(send(this, jm_paint, [l_g]))]).

