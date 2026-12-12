% Generated Code Do Not Modify

jclass('JcPoints20kPickedUpLayerInterfaceFactory', 'JcPickedUpLayerInterfaceFactory', ['JcPickupProcessorInterface'], [f_pool = null], ['pickedUpLayerInterfaceFactoryInterface' = null], 'org.allbinary.game.ag.layer.pickup.points', class).

jmethod('JcPoints20kPickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcPickedUpLayerInterfaceFactory', jclinit, [])),
        set(sf('JcPoints20kPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))]).

    
jmethod('JcPoints20kPickedUpLayerInterfaceFactory', s, jm_init, [],
    [nop,
        set(sf('JcPoints20kPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), new('JcPoints20kPickedUpLayerInterfaceFactory', []))]).

    
jmethod('JcPoints20kPickedUpLayerInterfaceFactory', s, jnew, [],
    [ret(alloc('JcPoints20kPickedUpLayerInterfaceFactory', jinit_JcPoints20kPickedUpLayerInterfaceFactory, [], false))]).

jmethod('JcPoints20kPickedUpLayerInterfaceFactory', i, jinit_JcPoints20kPickedUpLayerInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcPickedUpLayerInterfaceFactory', jinit_JcPickedUpLayerInterfaceFactory, [fld(scall('JcPickedUpLayerTypeFactory', jm_getInstance, []), f_POINTS), scall('JcIconLayerFactory', jm_getInstance, [send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcPointsResources', jm_getInstance, []), f_RESOURCE_2)]), jm_getInstance, [0]), 10, 10]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcPointsResources', jm_getInstance, []), f_RESOURCE_2)]), jm_getInstance, [0])])),
        set(fld(this, f_pool), new('JcPointsLayerCircularStaticPool', [new('JcPointsLayerFactory', [bin(i, mul, send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_getCompetitionValue, []), 20000)]), 1]))]).

    
jmethod('JcPoints20kPickedUpLayerInterfaceFactory', i, jm_getTotal, [],
    [nop,
        ret(1)]).

    
jmethod('JcPoints20kPickedUpLayerInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPoints20kPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'))]).

    
jmethod('JcPoints20kPickedUpLayerInterfaceFactory', i, jm_process, [l_sourceLayerInterface],
    [nop,
        do(send(fld(this, f_pool), jm_visit, [l_sourceLayerInterface]))]).

