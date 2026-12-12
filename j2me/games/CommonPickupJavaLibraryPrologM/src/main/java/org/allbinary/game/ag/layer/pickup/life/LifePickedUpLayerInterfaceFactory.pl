% Generated Code Do Not Modify

jclass('JcLifePickedUpLayerInterfaceFactory', 'JcPickedUpLayerInterfaceFactory', ['JcPickupProcessorInterface'], [f_pool = null], ['pickedUpLayerInterfaceFactoryInterface' = null], 'org.allbinary.game.ag.layer.pickup.life', class).

jmethod('JcLifePickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcPickedUpLayerInterfaceFactory', jclinit, [])),
        set(sf('JcLifePickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))]).

    
jmethod('JcLifePickedUpLayerInterfaceFactory', s, jm_init, [],
    [nop,
        set(sf('JcLifePickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), new('JcLifePickedUpLayerInterfaceFactory', []))]).

    
jmethod('JcLifePickedUpLayerInterfaceFactory', s, jnew, [],
    [ret(alloc('JcLifePickedUpLayerInterfaceFactory', jinit_JcLifePickedUpLayerInterfaceFactory, [], false))]).

jmethod('JcLifePickedUpLayerInterfaceFactory', i, jinit_JcLifePickedUpLayerInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcPickedUpLayerInterfaceFactory', jinit_JcPickedUpLayerInterfaceFactory, [fld(scall('JcPickedUpLayerTypeFactory', jm_getInstance, []), f_LIFE), scall('JcIconLayerFactory', jm_getInstance, [send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcLifeResources', jm_getInstance, []), f_RESOURCE)]), jm_getInstance, [0]), 10, 10]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcLifeResources', jm_getInstance, []), f_RESOURCE)]), jm_getInstance, [0])])),
        set(fld(this, f_pool), new('JcLifeLayerCircularStaticPool', [new('JcLifeLayerFactory', []), 1]))]).

    
jmethod('JcLifePickedUpLayerInterfaceFactory', i, jm_getTotal, [],
    [nop,
        ret(1)]).

    
jmethod('JcLifePickedUpLayerInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLifePickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'))]).

    
jmethod('JcLifePickedUpLayerInterfaceFactory', i, jm_process, [l_sourceLayerInterface],
    [nop,
        do(send(fld(this, f_pool), jm_visit, [l_sourceLayerInterface]))]).

