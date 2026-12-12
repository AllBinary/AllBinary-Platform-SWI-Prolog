% Generated Code Do Not Modify

jclass('JcAdjustCustomTextAnimation', 'JcCustomTextAnimation', [], [f_dx = 0, f_dy = 0], [], 'org.allbinary.animation.text', class).

jmethod('JcAdjustCustomTextAnimation', s, jclinit, [],
    [nop,
        do(scall('JcCustomTextAnimation', jclinit, []))]).

    
jmethod('JcAdjustCustomTextAnimation', s, jnew, [l_text, l_fontSize, l_dx, l_dy, l_animationBehavior],
    [ret(alloc('JcAdjustCustomTextAnimation', jinit_JcAdjustCustomTextAnimation, [l_text, l_fontSize, l_dx, l_dy, l_animationBehavior], false))]).

jmethod('JcAdjustCustomTextAnimation', i, jinit_JcAdjustCustomTextAnimation, [l_text, l_fontSize, l_dx, l_dy, l_animationBehavior],
    [nop,
        do(nv(this, 'JcCustomTextAnimation', jinit_JcCustomTextAnimation, [l_text, l_fontSize, l_animationBehavior])),
        set(fld(this, f_dx), l_dx),
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustCustomTextAnimation', i, jm_getDx, [],
    [nop,
        ret(fld(this, f_dx))]).

    
jmethod('JcAdjustCustomTextAnimation', i, jm_setDx, [l_dx],
    [nop,
        set(fld(this, f_dx), l_dx)]).

    
jmethod('JcAdjustCustomTextAnimation', i, jm_getDy, [],
    [nop,
        ret(fld(this, f_dy))]).

    
jmethod('JcAdjustCustomTextAnimation', i, jm_setDy, [l_dy],
    [nop,
        set(fld(this, f_dy), l_dy)]).

    
jmethod('JcAdjustCustomTextAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCustomTextAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(sup(this, 'JcCustomTextAnimation', jm_paintXY, [l_graphics, bin(i, add, l_x, fld(this, f_dx)), bin(i, add, l_y, fld(this, f_dy))]))]).

