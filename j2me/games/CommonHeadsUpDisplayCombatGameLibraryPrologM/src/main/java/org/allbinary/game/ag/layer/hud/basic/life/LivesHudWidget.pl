% Generated Code Do Not Modify

jclass('JcLivesHudWidget', 'JcBasicHud', ['JcPaintableInterface'], [f_lifeInterface = null, f_xArray = null, f_animationInterface = null], [], 'org.allbinary.game.ag.layer.hud.basic.life', class).

jmethod('JcLivesHudWidget', s, jclinit, [],
    [nop,
        do(scall('JcBasicHud', jclinit, []))]).

    
jmethod('JcLivesHudWidget', s, jnew, [l_animationInterface, l_lifeInterface, l_location, l_direction],
    [ret(alloc('JcLivesHudWidget', jinit_JcLivesHudWidget, [l_animationInterface, l_lifeInterface, l_location, l_direction], false))]).

jmethod('JcLivesHudWidget', i, jinit_JcLivesHudWidget, [l_animationInterface, l_lifeInterface, l_location, l_direction],
    [nop,
        do(nv(this, 'JcBasicHud', jinit_JcBasicHud, [l_location, l_direction, 2, fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        set(fld(this, f_lifeInterface), l_lifeInterface),
        local(l_size, conv(i, send(send(this, jm_getLifeInterface, []), jm_getMaxlives, []))),
        set(fld(this, f_xArray), newarr([l_size], 0)),
        set(fld(this, f_animationInterface), l_animationInterface),
        set(fld(this, f_updateMaxWidth), bin(i, mul, conv(i, send(fld(this, f_lifeInterface), jm_getMaxlives, [])), 16)),
        set(fld(this, f_updateMaxHeight), 16)]).

    
jmethod('JcLivesHudWidget', i, jm_updateMeasurement, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics]))], []),
        do(sup(this, 'JcBasicHud', jm_updateMeasurement, [l_graphics])),
        local(l_maxLives, conv(i, send(send(this, jm_getLifeInterface, []), jm_getMaxlives, []))),
        for([local(l_index, 0)], cmp(lt, l_index, l_maxLives), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_xArray), l_index), bin(i, add, send(this, jm_getX, []), bin(i, mul, l_index, 16)))])]).

    
jmethod('JcLivesHudWidget', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        if(any([and(ne(l_displayChangeEvent, null), not(inst(l_displayChangeEvent, 'JcDisplayChangeEvent')))]), [ret(sup(this, 'JcBasicHud', jm_onDisplayChangeEvent, [l_displayChangeEvent]))], []),
        do(sup(this, 'JcBasicHud', jm_onDisplayChangeEvent, [l_displayChangeEvent])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcLivesHudWidget', i, jm_setX, [l_x],
    [nop,
        do(sup(this, 'JcBasicHud', jm_setX, [l_x])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcLivesHudWidget', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        for([local(l_index, conv(i, send(send(this, jm_getLifeInterface, []), jm_get, [])))], cmp(ge, pre(l_index, i, -1), 0), [], [
            do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, idx(fld(this, f_xArray), l_index), send(this, jm_getY, [])]))])]).

    
jmethod('JcLivesHudWidget', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcLivesHudWidget', i, jm_getLifeInterface, [],
    [nop,
        ret(fld(this, f_lifeInterface))]).

