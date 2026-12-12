% Generated Code Do Not Modify

jclass('JcHealthIncludingLifeBar', 'JcPaintable', ['JcHealthListenerInterface'], [f_animationInterface = null, f_life = null, f_healthInterface = null, f_allbinaryLayer = null], [], 'org.allbinary.game.ag.life', class).

jmethod('JcHealthIncludingLifeBar', s, jclinit, [],
    [nop,
        do(scall('JcPaintable', jclinit, []))]).

    
jmethod('JcHealthIncludingLifeBar', s, jm_createHealthIncludingLifeBar, [l_layerInterface, l_life, l_healthInterface, l_location, l_direction],
    [nop,
        ret(new('JcHealthIncludingLifeBar', [l_layerInterface, l_life, l_healthInterface, new('JcHealthBarTwodAnimation', [l_layerInterface, l_location]), l_direction]))]).

    
jmethod('JcHealthIncludingLifeBar', s, jnew, [l_layerInterface, l_life, l_healthInterface, l_animationInterface, l_direction],
    [ret(alloc('JcHealthIncludingLifeBar', jinit_JcHealthIncludingLifeBar, [l_layerInterface, l_life, l_healthInterface, l_animationInterface, l_direction], false))]).

jmethod('JcHealthIncludingLifeBar', i, jinit_JcHealthIncludingLifeBar, [l_layerInterface, l_life, l_healthInterface, l_animationInterface, l_direction],
    [nop,
        do(nv(this, 'JcPaintable', jinit_JcPaintable, [])),
        set(fld(this, f_allbinaryLayer), l_layerInterface),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_life), l_life),
        set(fld(this, f_healthInterface), l_healthInterface),
        do(send(fld(this, f_healthInterface), jm_addListener, [this])),
        do(send(this, jm_onHealthChange, []))]).

    
jmethod('JcHealthIncludingLifeBar', i, jm_onHealthChange, [],
    [nop,
        do(send(fld(this, f_animationInterface), jm_onHealthChange, [bin(i, div, bin(i, mul, bin(i, add, send(fld(this, f_healthInterface), jm_getHealth, []), bin(i, mul, send(fld(this, f_healthInterface), jm_getMaxHealth, []), conv(i, send(fld(this, f_life), jm_get, [])))), send(fld(this, f_allbinaryLayer), jm_getWidth, [])), bin(i, add, send(fld(this, f_healthInterface), jm_getMaxHealth, []), bin(i, mul, send(fld(this, f_healthInterface), jm_getMaxHealth, []), conv(i, send(fld(this, f_life), jm_getStartLives, [])))))]))]).

    
jmethod('JcHealthIncludingLifeBar', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, 0, 0]))]).

    
jmethod('JcHealthIncludingLifeBar', i, jm_paintThreed, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcPaintable', jm_paintThreed, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, 0, 0, 0]))]).

