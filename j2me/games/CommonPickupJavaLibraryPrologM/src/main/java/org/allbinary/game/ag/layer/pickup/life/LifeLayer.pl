% Generated Code Do Not Modify

jclass('JcLifeLayer', 'JcAllBinaryLayer', ['JcLifeVisitorInterface'], [], [], 'org.allbinary.game.ag.layer.pickup.life', class).

jmethod('JcLifeLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayer', jclinit, []))]).

    
jmethod('JcLifeLayer', s, jnew, [],
    [ret(alloc('JcLifeLayer', jinit_JcLifeLayer, [], false))]).

jmethod('JcLifeLayer', i, jinit_JcLifeLayer, [],
    [nop,
        do(nv(this, 'JcAllBinaryLayer', jinit_JcAllBinaryLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0]), scall('JcViewPosition', jm_getInstanceD, [])]))]).

    
jmethod('JcLifeLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcLifeLayer', i, jm_visit, [l_lifeInterface],
    [nop,
        do(send(l_lifeInterface, jm_add, [conv(s, 1)]))]).

