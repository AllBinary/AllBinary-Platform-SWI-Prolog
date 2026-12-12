% Generated Code Do Not Modify

jclass('JcBoundBounceAI', 'JcBasicAI', [], [f_currentRelativeAngle = 0, f_layerBounds = null, f_boundsVisitorInterface = null], [], 'org.allbinary.game.ag.ai', class).

jmethod('JcBoundBounceAI', s, jclinit, [],
    [nop,
        do(scall('JcBasicAI', jclinit, []))]).

    
jmethod('JcBoundBounceAI', s, jnew, [l_ownerLayerInterface, l_gameInput, l_layerBounds, l_boundsVisitorInterface],
    [ret(alloc('JcBoundBounceAI', jinit_JcBoundBounceAI, [l_ownerLayerInterface, l_gameInput, l_layerBounds, l_boundsVisitorInterface], false))]).

jmethod('JcBoundBounceAI', i, jinit_JcBoundBounceAI, [l_ownerLayerInterface, l_gameInput, l_layerBounds, l_boundsVisitorInterface],
    [nop,
        do(nv(this, 'JcBasicAI', jinit_JcBasicAI, [l_ownerLayerInterface, l_gameInput])),
        set(fld(this, f_currentRelativeAngle), 0),
        set(fld(this, f_layerBounds), l_layerBounds),
        set(fld(this, f_boundsVisitorInterface), l_boundsVisitorInterface)]).

    
jmethod('JcBoundBounceAI', i, jm_paint, [l_graphics],
    [nop,
        local(l_rectange, send(fld(this, f_layerBounds), jm_getRectangleP, [])),
        do(send(l_graphics, jm_drawRect, [send(send(l_rectange, jm_getPoint, []), jm_getX, []), send(send(l_rectange, jm_getPoint, []), jm_getY, []), send(l_rectange, jm_getWidth, []), send(l_rectange, jm_getHeight, [])]))]).

    
jmethod('JcBoundBounceAI', i, jm_processAI, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicAI', jm_processAI, [l_allBinaryLayerManager]))], []),
        do(send(fld(this, f_layerBounds), jm_visit, [fld(this, f_boundsVisitorInterface)]))]).

