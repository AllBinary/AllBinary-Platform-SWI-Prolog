% Generated Code Do Not Modify

jclass('JcHealPickedUpLayerInterfaceFactory', 'JcPickedUpLayerInterfaceFactory', ['JcPickupProcessorInterface'], [f_pool = null], ['pickedUpLayerInterfaceFactoryInterface' = null], 'org.allbinary.game.ag.layer.pickup.health', class).

jmethod('JcHealPickedUpLayerInterfaceFactory', s, jclinit, [],
    [nop,
        do(scall('JcPickedUpLayerInterfaceFactory', jclinit, [])),
        set(sf('JcHealPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))]).

    
jmethod('JcHealPickedUpLayerInterfaceFactory', s, jm_init, [],
    [nop,
        set(sf('JcHealPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'), new('JcHealPickedUpLayerInterfaceFactory', []))]).

    
jmethod('JcHealPickedUpLayerInterfaceFactory', s, jnew, [],
    [ret(alloc('JcHealPickedUpLayerInterfaceFactory', jinit_JcHealPickedUpLayerInterfaceFactory, [], false))]).

jmethod('JcHealPickedUpLayerInterfaceFactory', i, jinit_JcHealPickedUpLayerInterfaceFactory, [],
    [nop,
        do(nv(this, 'JcPickedUpLayerInterfaceFactory', jinit_JcPickedUpLayerInterfaceFactory, [fld(scall('JcPickedUpLayerTypeFactory', jm_getInstance, []), f_HEAL), scall('JcIconLayerFactory', jm_getInstance, [send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcHealthResources', jm_getInstance, []), f_RESOURCE)]), jm_getInstance, [0]), 10, 10]), send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcHealthResources', jm_getInstance, []), f_RESOURCE)]), jm_getInstance, [0])])),
        set(fld(this, f_pool), new('JcHealLayerCircularStaticPool', [new('JcHealLayerFactory', []), 1]))]).

    
jmethod('JcHealPickedUpLayerInterfaceFactory', i, jm_getTotal, [],
    [nop,
        ret(1)]).

    
jmethod('JcHealPickedUpLayerInterfaceFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcHealPickedUpLayerInterfaceFactory', 'pickedUpLayerInterfaceFactoryInterface'))]).

    
jmethod('JcHealPickedUpLayerInterfaceFactory', i, jm_process, [l_sourceLayerInterface],
    [nop,
        do(send(fld(this, f_pool), jm_visit, [l_sourceLayerInterface]))]).

