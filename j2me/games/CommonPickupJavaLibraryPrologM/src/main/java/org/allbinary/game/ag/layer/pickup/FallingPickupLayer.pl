% Generated Code Do Not Modify

jclass('JcFallingPickupLayer', 'JcPickupLayer', ['JcTickableInterface'], [], ['NAME' = null], 'org.allbinary.game.ag.layer.pickup', class).

jmethod('JcFallingPickupLayer', s, jclinit, [],
    [nop,
        do(scall('JcPickupLayer', jclinit, [])),
        set(sf('JcFallingPickupLayer', 'NAME'), "FallingPickupLayer")]).

    
jmethod('JcFallingPickupLayer', s, jnew, [l_remoteInfo],
    [ret(alloc('JcFallingPickupLayer', jinit_JcFallingPickupLayer, [l_remoteInfo], false))]).

jmethod('JcFallingPickupLayer', i, jinit_JcFallingPickupLayer, [l_remoteInfo],
    [nop,
        do(nv(this, 'JcPickupLayer', jinit_JcPickupLayer, [sf('JcFallingPickupLayer', 'NAME'), l_remoteInfo, 0, sf('JcCountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]), new('JcRectangle', [fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO), 0, 0]), scall('JcViewPosition', jm_getInstanceD, [])]))]).

    
jmethod('JcFallingPickupLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        do(send(this, jm_setPosition, [fld(this, f_x), bin(i, add, fld(this, f_y), 1), fld(this, f_z)]))]).

    
jmethod('JcFallingPickupLayer', i, jm_implmentsTickableInterface, [],
    [nop,
        ret(true)]).

