% Generated Code Do Not Modify

jclass('JcFillAnimation', 'JcIndexedAnimation', [], [f_pixelBuffer = null, f_width = 0, f_height = 0], [], 'org.allbinary.animation', class).

jmethod('JcFillAnimation', s, jclinit, [],
    [nop,
        do(scall('JcIndexedAnimation', jclinit, []))]).

    
jmethod('JcFillAnimation', s, jnew, [l_pixelBuffer, l_width, l_height, l_animationBehavior],
    [ret(alloc('JcFillAnimation', jinit_JcFillAnimation, [l_pixelBuffer, l_width, l_height, l_animationBehavior], false))]).

jmethod('JcFillAnimation', i, jinit_JcFillAnimation, [l_pixelBuffer, l_width, l_height, l_animationBehavior],
    [nop,
        do(nv(this, 'JcIndexedAnimation', jinit_JcIndexedAnimation, [l_animationBehavior])),
        set(fld(this, f_width), 100),
        set(fld(this, f_height), 100),
        set(fld(this, f_pixelBuffer), l_pixelBuffer)]).

    
jmethod('JcFillAnimation', i, jm_setBasicColorP, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getBasicColorP, []), null), ne(send(send(this, jm_getBasicColorP, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcIndexedAnimation', jm_setBasicColorP, [l_basicColor])),
        if(l_changed, [
            do(send(this, jm_updateModifiers, []))], [])]).

    
jmethod('JcFillAnimation', i, jm_changeBasicColor, [l_basicColor],
    [nop,
        local(l_changed, false),
        if(or(eq(send(this, jm_getChangeBasicColor, []), null), ne(send(send(this, jm_getChangeBasicColor, []), jm_intValue, []), send(l_basicColor, jm_intValue, []))), [
            set(l_changed, true)], []),
        do(sup(this, 'JcIndexedAnimation', jm_changeBasicColor, [l_basicColor])),
        if(l_changed, [
            do(send(this, jm_updateModifiers, []))], [])]).

    
jmethod('JcFillAnimation', i, jm_setAlpha, [l_alpha],
    [nop,
        local(l_changed, false),
        if(ne(fld(this, f_alphaP), l_alpha), [
            set(l_changed, true)], []),
        do(sup(this, 'JcIndexedAnimation', jm_setAlpha, [l_alpha])),
        if(l_changed, [
            do(send(this, jm_updateModifiers, []))], [])]).

    
jmethod('JcFillAnimation', i, jm_setScale, [l_scaleX, l_scaleY],
    [nop]).

    
jmethod('JcFillAnimation', i, jm_setMaxScale, [l_maxScaleX, l_maxScaleY],
    [nop]).

    
jmethod('JcFillAnimation', i, jm_updateModifiers, [],
    [nop]).

    
jmethod('JcFillAnimation', i, jm_paint, [l_g],
    [nop,
        do(send(l_g, jm_drawRGB, [fld(this, f_pixelBuffer), 0, fld(this, f_width), 0, 0, fld(this, f_width), fld(this, f_height), true]))]).

