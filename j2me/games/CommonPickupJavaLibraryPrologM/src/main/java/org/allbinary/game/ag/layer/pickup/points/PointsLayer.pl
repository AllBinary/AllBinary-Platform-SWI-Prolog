% Generated Code Do Not Modify

jclass('JcPointsLayer', 'JcAllBinaryLayer', [], [f_points = 0], [], 'org.allbinary.game.ag.layer.pickup.points', class).

jmethod('JcPointsLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayer', jclinit, []))]).

    
jmethod('JcPointsLayer', s, jnew, [l_points],
    [ret(alloc('JcPointsLayer', jinit_JcPointsLayer, [l_points], false))]).

jmethod('JcPointsLayer', i, jinit_JcPointsLayer, [l_points],
    [nop,
        do(nv(this, 'JcAllBinaryLayer', jinit_JcAllBinaryLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0]), scall('JcViewPosition', jm_getInstanceD, [])])),
        set(fld(this, f_points), l_points)]).

    
jmethod('JcPointsLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcPointsLayer', i, jm_visit, [l_scoreableInterface],
    [nop,
        do(send(l_scoreableInterface, jm_addPoints, [fld(this, f_points)]))]).

