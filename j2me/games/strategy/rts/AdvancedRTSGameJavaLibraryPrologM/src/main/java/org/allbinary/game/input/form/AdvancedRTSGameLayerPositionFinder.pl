% Generated Code Do Not Modify

jclass('JcAdvancedRTSGameLayerPositionFinder', 'JObject', ['JcLayerPositionFinderInterface'], [], ['instance' = null], 'org.allbinary.game.input.form', class).

jmethod('JcAdvancedRTSGameLayerPositionFinder', s, jclinit, [],
    [nop,
        set(sf('JcAdvancedRTSGameLayerPositionFinder', 'instance'), new('JcAdvancedRTSGameLayerPositionFinder', []))]).

    
jmethod('JcAdvancedRTSGameLayerPositionFinder', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAdvancedRTSGameLayerPositionFinder', 'instance'))]).

    
jmethod('JcAdvancedRTSGameLayerPositionFinder', s, jnew, [],
    [ret(alloc('JcAdvancedRTSGameLayerPositionFinder', jinit_JcAdvancedRTSGameLayerPositionFinder, [], false))]).

jmethod('JcAdvancedRTSGameLayerPositionFinder', i, jinit_JcAdvancedRTSGameLayerPositionFinder, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAdvancedRTSGameLayerPositionFinder', i, jm_getLayerInterface, [l_geographicMapCellPosition],
    [nop,
        local(l_layerInterface, send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_getLayerInterface, [l_geographicMapCellPosition])),
        if(eq(l_layerInterface, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')), [
            set(l_layerInterface, send(scall('JcWaypointCellPositionHistory', jm_getInstance, []), jm_getLayerInterface, [l_geographicMapCellPosition]))], []),
        ret(l_layerInterface)]).

