% Generated Code Do Not Modify

jclass('JcRTSGameLayerPositionFinder', 'JObject', ['JcLayerPositionFinderInterface'], [], ['instance' = null], 'org.allbinary.game.input', class).

jmethod('JcRTSGameLayerPositionFinder', s, jclinit, [],
    [nop,
        set(sf('JcRTSGameLayerPositionFinder', 'instance'), new('JcRTSGameLayerPositionFinder', []))]).

    
jmethod('JcRTSGameLayerPositionFinder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRTSGameLayerPositionFinder', 'instance'))]).

    
jmethod('JcRTSGameLayerPositionFinder', s, jnew, [],
    [ret(alloc('JcRTSGameLayerPositionFinder', jinit_JcRTSGameLayerPositionFinder, [], false))]).

jmethod('JcRTSGameLayerPositionFinder', i, jinit_JcRTSGameLayerPositionFinder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRTSGameLayerPositionFinder', i, jm_getLayerInterface, [l_geographicMapCellPosition],
    [nop,
        ret(send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_getLayerInterface, [l_geographicMapCellPosition]))]).

