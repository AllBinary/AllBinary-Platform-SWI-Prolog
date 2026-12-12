% Generated Code Do Not Modify

jclass('JcAllBinaryTiledLayerFactory', 'JObject', ['JcAllBinaryTiledLayerFactoryInterface'], [], [], 'org.allbinary.game.layer', class).

jmethod('JcAllBinaryTiledLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcAllBinaryTiledLayerFactory', s, jnew, [],
    [ret(alloc('JcAllBinaryTiledLayerFactory', jinit_JcAllBinaryTiledLayerFactory, [], false))]).

jmethod('JcAllBinaryTiledLayerFactory', i, jinit_JcAllBinaryTiledLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAllBinaryTiledLayerFactory', i, jm_getInstance, [l_raceTrackInfo, l_raceTrackData],
    [nop,
        local(l_allbinaryTiledLayer, null),
        local(l_tiledLayer, send(new('JcTiledLayerFactory', []), jm_getInstance, [l_raceTrackData])),
        set(l_allbinaryTiledLayer, new('JcAllBinaryJ2METiledLayer', [send(l_raceTrackData, jm_getId, []), l_tiledLayer, send(l_raceTrackData, jm_getMapArray, []), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), jm_intValue, [])])),
        do(send(l_allbinaryTiledLayer, jm_setCells, [send(l_raceTrackData, jm_getMapArray, [])])),
        ret(l_allbinaryTiledLayer)]).

    
jmethod('JcAllBinaryTiledLayerFactory', i, jm_getMiniInstance, [l_raceTrackData],
    [nop,
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_tiledLayer, send(new('JcTiledLayerFactory', []), jm_getMiniInstance, [l_raceTrackData])),
        local(l_allbinaryTiledLayer, new('JcAllBinaryJ2METiledLayer', [send(l_smallIntegerSingletonFactory, jm_getAt, [bin(i, add, bin(i, add, send(send(l_raceTrackData, jm_getId, []), jm_intValue, []), 100), 1)]), l_tiledLayer, send(l_raceTrackData, jm_getMapArray, []), send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), jm_intValue, [])])),
        do(send(l_allbinaryTiledLayer, jm_setCells, [send(l_raceTrackData, jm_getMapArray, [])])),
        ret(l_allbinaryTiledLayer)]).

