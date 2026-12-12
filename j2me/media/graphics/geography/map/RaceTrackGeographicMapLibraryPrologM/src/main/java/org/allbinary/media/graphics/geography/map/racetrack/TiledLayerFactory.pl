% Generated Code Do Not Modify

jclass('JcTiledLayerFactory', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.map.racetrack', class).

jmethod('JcTiledLayerFactory', s, jclinit, [],
    [nop]).

jmethod('JcTiledLayerFactory', s, jnew, [],
    [ret(alloc('JcTiledLayerFactory', jinit_JcTiledLayerFactory, [], false))]).

jmethod('JcTiledLayerFactory', i, jinit_JcTiledLayerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTiledLayerFactory', i, jm_getInstance, [l_raceTrackData],
    [nop,
        local(l_mapArray, send(l_raceTrackData, jm_getMapArray, [])),
        ret(new('JcTiledLayer', [alen(idx(l_mapArray, 0)), alen(l_mapArray), send(l_raceTrackData, jm_getTileSetImage, []), send(l_raceTrackData, jm_getCellWidth, []), send(l_raceTrackData, jm_getCellHeight, [])]))]).

    
jmethod('JcTiledLayerFactory', i, jm_getMiniInstance, [l_raceTrackData],
    [nop,
        local(l_mapArray, send(l_raceTrackData, jm_getMapArray, [])),
        ret(new('JcTiledLayer', [alen(idx(l_mapArray, 0)), alen(l_mapArray), send(l_raceTrackData, jm_getMiniTileSetImage, []), send(l_raceTrackData, jm_getMiniCellWidth, []), send(l_raceTrackData, jm_getMiniCellHeight, [])]))]).

