% Generated Code Do Not Modify

jclass('JcFallingPickupLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [], [], 'org.allbinary.game.ag.layer.pickup', class).

jmethod('JcFallingPickupLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcFallingPickupLayerFactory', s, jnew, [],
    [ret(alloc('JcFallingPickupLayerFactory', jinit_JcFallingPickupLayerFactory, [], false))]).

jmethod('JcFallingPickupLayerFactory', i, jinit_JcFallingPickupLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcFallingPickupLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcFallingPickupLayer', [sf('JcRemoteInfo', 'REMOTE_INFO')]))]).

