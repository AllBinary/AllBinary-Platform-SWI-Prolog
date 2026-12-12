% Generated Code Do Not Modify

jclass('JcAdjustedSpriteIndexedAnimation', 'JcSpriteIndexedAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.image.sprite', class).

jmethod('JcAdjustedSpriteIndexedAnimation', s, jclinit, [],
    [nop,
        do(scall('JcSpriteIndexedAnimation', jclinit, []))]).

    
jmethod('JcAdjustedSpriteIndexedAnimation', s, jnew, [l_sprite, l_image, l_basicColorArray, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustedSpriteIndexedAnimation', jinit_JcAdjustedSpriteIndexedAnimation, [l_sprite, l_image, l_basicColorArray, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustedSpriteIndexedAnimation', i, jinit_JcAdjustedSpriteIndexedAnimation, [l_sprite, l_image, l_basicColorArray, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcSpriteIndexedAnimation', jinit_JcSpriteIndexedAnimation, [l_sprite, l_image, l_basicColorArray, l_animationBehavior])),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustedSpriteIndexedAnimation', i, jm_paintFrame, [l_graphics, l_frame, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcSpriteIndexedAnimation', jm_paintFrame, [l_graphics, l_frame, l_x, l_y]))], []),
        do(send(this, jm_setFrame, [l_frame])),
        do(send(fld(this, f_sprite), jm_setPosition, [bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))])),
        do(sup(this, 'JcSpriteIndexedAnimation', jm_paint, [l_graphics]))]).

    
jmethod('JcAdjustedSpriteIndexedAnimation', i, jm_paintXY, [l_g, l_x, l_y],
    [nop,
        if(any([and(ne(l_g, null), not(inst(l_g, 'JcGraphics')))]), [ret(sup(this, 'JcSpriteIndexedAnimation', jm_paintXY, [l_g, l_x, l_y]))], []),
        do(send(fld(this, f_sprite), jm_setPosition, [bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))])),
        do(sup(this, 'JcSpriteIndexedAnimation', jm_paint, [l_g]))]).

    
jmethod('JcAdjustedSpriteIndexedAnimation', i, jm_paint, [l_g],
    [nop,
        if(any([and(ne(l_g, null), not(inst(l_g, 'JcGraphics')))]), [ret(sup(this, 'JcSpriteIndexedAnimation', jm_paint, [l_g]))], []),
        do(send(fld(this, f_sprite), jm_setPosition, [fld(this, f_dx), fld(this, f_dy)])),
        do(sup(this, 'JcSpriteIndexedAnimation', jm_paint, [l_g]))]).

