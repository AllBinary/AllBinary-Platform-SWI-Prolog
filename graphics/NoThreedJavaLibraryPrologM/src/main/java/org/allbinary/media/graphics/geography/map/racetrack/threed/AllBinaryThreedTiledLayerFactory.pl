% Generated Code Do Not Modify

jclass('JcAllBinaryThreedTiledLayerFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.media.graphics.geography.map.racetrack.threed', class).

jmethod('JcAllBinaryThreedTiledLayerFactory', s, jclinit, [],
    [nop,
        set(sf('JcAllBinaryThreedTiledLayerFactory', 'instance'), new('JcAllBinaryThreedTiledLayerFactory', []))]).

jmethod('JcAllBinaryThreedTiledLayerFactory', s, jnew, [],
    [ret(alloc('JcAllBinaryThreedTiledLayerFactory', jinit_JcAllBinaryThreedTiledLayerFactory, [], false))]).

jmethod('JcAllBinaryThreedTiledLayerFactory', i, jinit_JcAllBinaryThreedTiledLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAllBinaryThreedTiledLayerFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAllBinaryThreedTiledLayerFactory', 'instance'))]).

    
jmethod('JcAllBinaryThreedTiledLayerFactory', i, jm_getInstance, [l_raceTrackInfo, l_raceTrackData],
    [nop,
        throw(new('JcException', ["No Threed"]))]).

