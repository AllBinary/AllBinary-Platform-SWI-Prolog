% Generated Code Do Not Modify

jclass('JcHealthBar', 'JcPaintable', ['JcHealthListenerInterface'], [f_animationInterface = null, f_healthInterface = null, f_allbinaryLayer = null], [], 'org.allbinary.game.health', class).

jmethod('JcHealthBar', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcHealthBar', s, jnew, [l_layerInterface, l_healthInterface, l_animationInterface, l_direction],
    [ret(alloc('JcHealthBar', jinit_JcHealthBar, [l_layerInterface, l_healthInterface, l_animationInterface, l_direction], false))]).

jmethod('JcHealthBar', i, jinit_JcHealthBar, [l_layerInterface, l_healthInterface, l_animationInterface, l_direction],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_allbinaryLayer), l_layerInterface),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_healthInterface), l_healthInterface),
        do(send(fld(this, f_healthInterface), jm_addListener, [this])),
        do(send(this, jm_onHealthChange, []))]).

    
jmethod('JcHealthBar', i, jm_onHealthChange, [],
    [nop,
        do(send(fld(this, f_animationInterface), jm_onHealthChange, [bin(i, div, bin(i, mul, send(fld(this, f_healthInterface), jm_getHealth, []), send(fld(this, f_allbinaryLayer), jm_getWidth, [])), send(fld(this, f_healthInterface), jm_getMaxHealth, []))]))]).

    
jmethod('JcHealthBar', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, 0, 0]))]).

    
jmethod('JcHealthBar', i, jm_paintThreed, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paintThreed, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, 0, 0, 0]))]).

