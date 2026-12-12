% Generated Code Do Not Modify

jclass('JcBaseDropCellPositionGenerator', 'JObject', ['JcDropCellPositionGeneratorInterface'], [], [], 'org.allbinary.media.graphics.geography.map.drop', class).

jmethod('JcBaseDropCellPositionGenerator', s, jclinit, [],
    [nop]).

jmethod('JcBaseDropCellPositionGenerator', s, jnew, [],
    [ret(alloc('JcBaseDropCellPositionGenerator', jinit_JcBaseDropCellPositionGenerator, [], false))]).

jmethod('JcBaseDropCellPositionGenerator', i, jinit_JcBaseDropCellPositionGenerator, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBaseDropCellPositionGenerator', i, jm_getName, [],
    [nop,
        ret(send(send(this, jm_getClass, []), jm_getName, []))]).

    
jmethod('JcBaseDropCellPositionGenerator', i, jm_update, [l_allBinaryGameLayerManager, l_geographicMapInterface],
    [nop]).

    
jmethod('JcBaseDropCellPositionGenerator', i, jm_isDropAllowedAt, [l_geographicMapCellPosition],
    [nop,
        ret(true)]).

    
jmethod('JcBaseDropCellPositionGenerator', i, jm_processTick, [l_allBinaryLayerManager],
    [nop]).

