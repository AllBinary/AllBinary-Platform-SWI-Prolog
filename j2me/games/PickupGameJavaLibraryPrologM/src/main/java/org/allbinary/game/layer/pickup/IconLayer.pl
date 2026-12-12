% Generated Code Do Not Modify

jclass('JcIconLayer', 'JcAllBinaryLayer', [], [f_animationInterface = null], ['NULL_ICON_LAYER' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcIconLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayer', jclinit, [])),
        set(sf('JcIconLayer', 'NULL_ICON_LAYER'), new('JcIconLayer', [send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]), 0, 0]))]).

    
jmethod('JcIconLayer', s, jnew, [l_animationInterface, l_width, l_height],
    [ret(alloc('JcIconLayer', jinit_JcIconLayer, [l_animationInterface, l_width, l_height], false))]).

jmethod('JcIconLayer', i, jinit_JcIconLayer, [l_animationInterface, l_width, l_height],
    [nop,
        do(nv(this, 'JcAllBinaryLayer', jinit_JcAllBinaryLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), l_width, l_height]), scall('JcViewPosition', jm_getInstanceD, [])])),
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcIconLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, fld(this, f_x), fld(this, f_y)]))]).

    
jmethod('JcIconLayer', i, jm_paintThreed, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_paintThreed, [l_graphics]))], []),
        do(send(fld(this, f_animationInterface), jm_paintThreedXYZ, [l_graphics, fld(this, f_x), fld(this, f_y), fld(this, f_z)]))]).

    
jmethod('JcIconLayer', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

