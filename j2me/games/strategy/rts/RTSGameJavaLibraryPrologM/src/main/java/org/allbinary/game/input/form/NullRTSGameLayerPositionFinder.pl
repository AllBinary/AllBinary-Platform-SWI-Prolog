% Generated Code Do Not Modify

jclass('JcNullRTSGameLayerPositionFinder', 'JObject', ['JcLayerPositionFinderInterface'], [], ['instance' = null], 'org.allbinary.game.input.form', class).

jmethod('JcNullRTSGameLayerPositionFinder', s, jclinit, [],
    [nop,
        set(sf('JcNullRTSGameLayerPositionFinder', 'instance'), new('JcNullRTSGameLayerPositionFinder', []))]).

    
jmethod('JcNullRTSGameLayerPositionFinder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullRTSGameLayerPositionFinder', 'instance'))]).

    
jmethod('JcNullRTSGameLayerPositionFinder', s, jnew, [],
    [ret(alloc('JcNullRTSGameLayerPositionFinder', jinit_JcNullRTSGameLayerPositionFinder, [], false))]).

jmethod('JcNullRTSGameLayerPositionFinder', i, jinit_JcNullRTSGameLayerPositionFinder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullRTSGameLayerPositionFinder', i, jm_getLayerInterface, [l_geographicMapCellPosition],
    [nop,
        local(l_layerInterface, send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_getLayerInterface, [l_geographicMapCellPosition])),
        ret(l_layerInterface)]).

