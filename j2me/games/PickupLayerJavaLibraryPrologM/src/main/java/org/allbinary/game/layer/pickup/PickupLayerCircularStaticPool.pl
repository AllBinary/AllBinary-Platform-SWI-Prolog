% Generated Code Do Not Modify

jclass('JcPickupLayerCircularStaticPool', 'JcAllBinaryLayerCircularPool', [], [], ['SINGLETON' = null], 'org.allbinary.game.layer.pickup', class).

jmethod('JcPickupLayerCircularStaticPool', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayerCircularPool', jclinit, [])),
        set(sf('JcPickupLayerCircularStaticPool', 'SINGLETON'), new('JcPickupLayerCircularStaticPool', []))]).

    
jmethod('JcPickupLayerCircularStaticPool', s, jnew, [],
    [ret(alloc('JcPickupLayerCircularStaticPool', jinit_JcPickupLayerCircularStaticPool, [], false))]).

jmethod('JcPickupLayerCircularStaticPool', i, jinit_JcPickupLayerCircularStaticPool, [],
    [nop,
        do(nv(this, 'JcAllBinaryLayerCircularPool', jinit_JcAllBinaryLayerCircularPool, []))]).

    
jmethod('JcPickupLayerCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPickupLayerCircularStaticPool', 'SINGLETON'))]).

    
jmethod('JcPickupLayerCircularStaticPool', i, jm_getInstanceXYZ, [l_pickedUpLayerInterfaceFactoryInterface, l_x, l_y, l_z],
    [nop,
        local(l_pickupLayer, send(this, jm_getNextInstance, [])),
        do(send(l_pickupLayer, jm_initXYZ, [l_x, l_y, l_z])),
        do(send(l_pickupLayer, jm_init, [l_pickedUpLayerInterfaceFactoryInterface, send(l_pickedUpLayerInterfaceFactoryInterface, jm_getAnimationInterface, [])])),
        ret(l_pickupLayer)]).

