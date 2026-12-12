% Generated Code Do Not Modify

jclass('JcPoints30kPickedUpLayerInterfaceFactory', 'JcPickedUpLayerInterfaceFactory', ['JcPickupProcessorInterface'], [f_pool = null], ['pickedUpLayerInterfaceFactoryInterface' = null], 'org.allbinary.game.ag.layer.pickup.points', class).

jmethod('JcPoints30kPickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcPickedUpLayerInterfaceFactory', jclinit, [])),
        set(sf('JcPoints30kPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))]).

    
jmethod('JcPoints30kPickedUpLayerInterfaceFactory', s, jm_init, [],
    [nop,
        set(sf('JcPoints30kPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), new('JcPoints30kPickedUpLayerInterfaceFactory', []))]).

    
jmethod('JcPoints30kPickedUpLayerInterfaceFactory', s, jnew, [],
    [ret(alloc('JcPoints30kPickedUpLayerInterfaceFactory', jinit_JcPoints30kPickedUpLayerInterfaceFactory, [], false))]).

jmethod('JcPoints30kPickedUpLayerInterfaceFactory', i, jinit_JcPoints30kPickedUpLayerInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcPickedUpLayerInterfaceFactory', jinit_JcPickedUpLayerInterfaceFactory, [fld(scall('JcPickedUpLayerTypeFactory', jm_getInstance, []), f_POINTS), scall('JcIconLayerFactory', jm_getInstance, [send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcPointsResources', jm_getInstance, []), f_RESOURCE_3)]), jm_getInstance, [0]), 10, 10]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcPointsResources', jm_getInstance, []), f_RESOURCE_3)]), jm_getInstance, [0])])),
        set(fld(this, f_pool), new('JcPointsLayerCircularStaticPool', [new('JcPointsLayerFactory', [bin(i, mul, send(scall('JcGameConfigurationUtil', jm_getInstance, []), jm_getCompetitionValue, []), 30000)]), 1]))]).

    
jmethod('JcPoints30kPickedUpLayerInterfaceFactory', i, jm_getTotal, [],
    [nop,
        ret(1)]).

    
jmethod('JcPoints30kPickedUpLayerInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPoints30kPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'))]).

    
jmethod('JcPoints30kPickedUpLayerInterfaceFactory', i, jm_process, [l_sourceLayerInterface],
    [nop,
        do(send(fld(this, f_pool), jm_visit, [l_sourceLayerInterface]))]).

