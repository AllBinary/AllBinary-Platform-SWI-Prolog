% Generated Code Do Not Modify

jclass('JcAdjustedCircleAnimation', 'JcCircleAnimation', [], [f_xAdjustment = 0, f_yAdjustment = 0], [], 'org.allbinary.animation.vector', class).

jmethod('JcAdjustedCircleAnimation', s, jclinit, [],
    [nop,
        do(scall('JcCircleAnimation', jclinit, []))]).

    
jmethod('JcAdjustedCircleAnimation', s, jm_createAnimation, [l_width, l_height, l_xAdjustment, l_yAdjustment, l_basicColor],
    [nop,
        local(l_adjustedCircleAnimation, new('JcAdjustedCircleAnimation', [l_width, l_height, l_basicColor])),
        do(send(l_adjustedCircleAnimation, jm_initXY, [l_xAdjustment, l_yAdjustment])),
        ret(l_adjustedCircleAnimation)]).

    
jmethod('JcAdjustedCircleAnimation', s, jm_createW, [l_width, l_height, l_innerWidth, l_basicColor],
    [nop,
        local(l_adjustedCircleAnimation, new('JcAdjustedCircleAnimation', [l_width, l_height, l_basicColor])),
        do(send(l_adjustedCircleAnimation, jm_init, [l_innerWidth])),
        ret(l_adjustedCircleAnimation)]).

    
jmethod('JcAdjustedCircleAnimation', s, jnew, [l_width, l_height, l_basicColor],
    [ret(alloc('JcAdjustedCircleAnimation', jinit_JcAdjustedCircleAnimation, [l_width, l_height, l_basicColor], false))]).

jmethod('JcAdjustedCircleAnimation', i, jinit_JcAdjustedCircleAnimation, [l_width, l_height, l_basicColor],
    [nop,
        do(nv(this, 'JcCircleAnimation', jinit_JcCircleAnimation, [l_width, l_height, l_basicColor]))]).

    
jmethod('JcAdjustedCircleAnimation', i, jm_initXY, [l_xAdjustment, l_yAdjustment],
    [nop,
        set(fld(this, f_xAdjustment), l_xAdjustment),
        set(fld(this, f_yAdjustment), l_yAdjustment)]).

    
jmethod('JcAdjustedCircleAnimation', i, jm_init, [l_innerWidth],
    [nop,
        if(scall('JcAndroidUtil', jm_isAndroid, []), [
            local(l_widthPortion, bin(i, div, bin(i, mul, bin(i, div, l_innerWidth, 3), 10), 7)),
            set(fld(this, f_xAdjustment), neg(i, bin(i, sub, bin(i, shr, fld(this, f_width), 1), l_widthPortion))),
            set(fld(this, f_yAdjustment), fld(this, f_xAdjustment))], [
            set(fld(this, f_xAdjustment), neg(i, bin(i, sub, bin(i, shr, fld(this, f_width), 1), l_innerWidth))),
            set(fld(this, f_yAdjustment), fld(this, f_xAdjustment))])]).

    
jmethod('JcAdjustedCircleAnimation', i, jm_paintXY, [l_graphics, l_x, l_y],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCircleAnimation', jm_paintXY, [l_graphics, l_x, l_y]))], []),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP3, [l_graphics, send(this, jm_getBasicColorP, []), send(this, jm_getColor, [])])),
        do(send(l_graphics, jm_drawArc, [bin(i, add, l_x, fld(this, f_xAdjustment)), bin(i, add, l_y, fld(this, f_yAdjustment)), fld(this, f_width), fld(this, f_height), 0, fld(this, f_TOTAL_ANGLE)]))]).

