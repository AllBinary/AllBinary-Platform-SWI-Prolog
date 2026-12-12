% Generated Code Do Not Modify

jclass('JcLifeLayerCircularStaticPool', 'JcAllBinaryLayerCircularPool', [], [], [], 'org.allbinary.game.ag.layer.pickup.life', class).

jmethod('JcLifeLayerCircularStaticPool', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerCircularPool', jclinit, []))]).

    
jmethod('JcLifeLayerCircularStaticPool', s, jnew, [l_allbinaryLayerFactoryInterface, l_total],
    [ret(alloc('JcLifeLayerCircularStaticPool', jinit_JcLifeLayerCircularStaticPool, [l_allbinaryLayerFactoryInterface, l_total], false))]).

jmethod('JcLifeLayerCircularStaticPool', i, jinit_JcLifeLayerCircularStaticPool, [l_allbinaryLayerFactoryInterface, l_total],
    [nop,
        do(nv(this, 'JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, [])),
        do(sup(this, 'JcAllBinaryLayerCircularPool', jm_initAllBinaryLayerCircularPool, [l_allbinaryLayerFactoryInterface, l_total]))]).

    
jmethod('JcLifeLayerCircularStaticPool', i, jm_visit, [l_sourceLayerInterface],
    [nop,
        local(l_lifeLayer, send(this, jm_getNextInstance, [])),
        local(l_lifeInterfaceCompositeInterface, l_sourceLayerInterface),
        local(l_lifeInterface, send(l_lifeInterfaceCompositeInterface, jm_getLifeInterface, [])),
        do(send(l_lifeLayer, jm_visit, [l_lifeInterface]))]).

