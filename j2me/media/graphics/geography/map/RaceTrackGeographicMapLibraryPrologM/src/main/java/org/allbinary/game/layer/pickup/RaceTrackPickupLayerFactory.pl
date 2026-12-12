% Generated Code Do Not Modify

jclass('JcRaceTrackPickupLayerFactory', 'JObject', ['JcAllBinaryLayerFactoryInterface'], [], [], 'org.allbinary.game.layer.pickup', class).

jmethod('JcRaceTrackPickupLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcRaceTrackPickupLayerFactory', s, jnew, [],
    [ret(alloc('JcRaceTrackPickupLayerFactory', jinit_JcRaceTrackPickupLayerFactory, [], false))]).

jmethod('JcRaceTrackPickupLayerFactory', i, jinit_JcRaceTrackPickupLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRaceTrackPickupLayerFactory', i, jm_getInstance, [],
    [nop,
        ret(new('JcRaceTrackPickupLayer', []))]).

