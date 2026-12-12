% Generated Code Do Not Modify

jclass('JcMineLayerCircularStaticPool', 'JObject', [], [], ['WEAPON_LAYER_CIRCULAR_STATIC_POOL' = null], 'org.allbinary.game.ag.layer.weapon.mine', class).

jmethod('JcMineLayerCircularStaticPool', s, jclinit, [],
    [nop,
        set(sf('JcMineLayerCircularStaticPool', 'WEAPON_LAYER_CIRCULAR_STATIC_POOL'), new('JcWeaponLayerCircularPool', []))]).

jmethod('JcMineLayerCircularStaticPool', s, jnew, [],
    [ret(alloc('JcMineLayerCircularStaticPool', jinit_JcMineLayerCircularStaticPool, [], false))]).

jmethod('JcMineLayerCircularStaticPool', i, jinit_JcMineLayerCircularStaticPool, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcMineLayerCircularStaticPool', s, jm_init, [l_viewPositionFactoryInterface],
    [nop,
        do(scall('JcMineCountedPickedUpLayerInterfaceFactory', jm_init, [])),
        do(send(sf('JcMineLayerCircularStaticPool', 'WEAPON_LAYER_CIRCULAR_STATIC_POOL'), jm_initAllBinaryLayerCircularPool, [new('JcMineLayerFactory', [l_viewPositionFactoryInterface]), 20]))]).

    
jmethod('JcMineLayerCircularStaticPool', s, jm_getInstance, [],
    [nop,
        ret(sf('JcMineLayerCircularStaticPool', 'WEAPON_LAYER_CIRCULAR_STATIC_POOL'))]).

