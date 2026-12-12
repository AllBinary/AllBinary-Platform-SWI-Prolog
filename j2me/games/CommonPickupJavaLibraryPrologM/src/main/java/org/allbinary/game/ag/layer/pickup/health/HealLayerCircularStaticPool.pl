% Generated Code Do Not Modify

jclass('JcHealLayerCircularStaticPool', 'JcAllBinaryLayerCircularPool', [], [], [], 'org.allbinary.game.ag.layer.pickup.health', class).

jmethod('JcHealLayerCircularStaticPool', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerCircularPool', jclinit, []))]).

    
jmethod('JcHealLayerCircularStaticPool', s, jnew, [l_allbinaryLayerFactoryInterface, l_total],
    [ret(alloc('JcHealLayerCircularStaticPool', jinit_JcHealLayerCircularStaticPool, [l_allbinaryLayerFactoryInterface, l_total], false))]).

jmethod('JcHealLayerCircularStaticPool', i, jinit_JcHealLayerCircularStaticPool, [l_allbinaryLayerFactoryInterface, l_total],
    [nop,
        do(nv(this, 'JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, [])),
        do(sup(this, 'JcAllBinaryLayerCircularPool', jm_initAllBinaryLayerCircularPool, [l_allbinaryLayerFactoryInterface, l_total]))]).

    
jmethod('JcHealLayerCircularStaticPool', i, jm_visit, [l_sourceLayerInterface],
    [nop,
        local(l_healLayer, send(this, jm_getNextInstance, [])),
        local(l_healthInterfaceCompositeInterface, l_sourceLayerInterface),
        local(l_healthInterface, send(l_healthInterfaceCompositeInterface, jm_getHealthInterface, [])),
        do(send(l_healLayer, jm_visit, [l_healthInterface]))]).

