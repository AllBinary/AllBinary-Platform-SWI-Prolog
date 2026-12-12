% Generated Code Do Not Modify

jclass('JcTileLayerPositionIntoViewPositionUtil', 'JObject', [], [], [], 'org.allbinary.game.view', class).

jmethod('JcTileLayerPositionIntoViewPositionUtil', s, jclinit, [],
    [nop]).

jmethod('JcTileLayerPositionIntoViewPositionUtil', s, jnew, [],
    [ret(alloc('JcTileLayerPositionIntoViewPositionUtil', jinit_JcTileLayerPositionIntoViewPositionUtil, [], false))]).

jmethod('JcTileLayerPositionIntoViewPositionUtil', i, jinit_JcTileLayerPositionIntoViewPositionUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTileLayerPositionIntoViewPositionUtil', s, jm_init, [l_gameCanvasInterface, l_viewPosition],
    [nop,
        local(l_geographicMapCompositeInterface, send(l_gameCanvasInterface, jm_getLayerManager, [])),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        do(send(l_viewPosition, jm_setTiledLayer, [l_tiledLayer]))]).

