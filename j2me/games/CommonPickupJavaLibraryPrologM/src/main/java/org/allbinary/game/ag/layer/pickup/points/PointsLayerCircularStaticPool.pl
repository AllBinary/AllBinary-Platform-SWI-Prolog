% Generated Code Do Not Modify

jclass('JcPointsLayerCircularStaticPool', 'JcAllBinaryLayerCircularPool', [], [], [], 'org.allbinary.game.ag.layer.pickup.points', class).

jmethod('JcPointsLayerCircularStaticPool', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerCircularPool', jclinit, []))]).

    
jmethod('JcPointsLayerCircularStaticPool', s, jnew, [l_allbinaryLayerFactoryInterface, l_total],
    [ret(alloc('JcPointsLayerCircularStaticPool', jinit_JcPointsLayerCircularStaticPool, [l_allbinaryLayerFactoryInterface, l_total], false))]).

jmethod('JcPointsLayerCircularStaticPool', i, jinit_JcPointsLayerCircularStaticPool, [l_allbinaryLayerFactoryInterface, l_total],
    [nop,
        do(nv(this, 'JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, [])),
        do(sup(this, 'JcAllBinaryLayerCircularPool', jm_initAllBinaryLayerCircularPool, [l_allbinaryLayerFactoryInterface, l_total]))]).

    
jmethod('JcPointsLayerCircularStaticPool', i, jm_visit, [l_sourceLayerInterface],
    [nop,
        local(l_pointsLayer, send(this, jm_getNextInstance, [])),
        local(l_scoreableInterface, l_sourceLayerInterface),
        do(send(l_pointsLayer, jm_visit, [l_scoreableInterface]))]).

