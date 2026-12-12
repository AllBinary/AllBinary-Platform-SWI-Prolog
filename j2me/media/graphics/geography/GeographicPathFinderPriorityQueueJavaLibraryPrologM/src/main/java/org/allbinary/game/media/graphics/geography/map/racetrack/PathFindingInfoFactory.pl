% Generated Code Do Not Modify

jclass('JcPathFindingInfoFactory', 'JcBasePathFindingInfoFactory', [], [f_pathFindingInfo = null, f_pathFinder = null], ['instance' = null, 'MAX' = 0], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcPathFindingInfoFactory', s, jclinit, [],
    [nop,
        do(scall('JcBasePathFindingInfoFactory', jclinit, [])),
        set(sf('JcPathFindingInfoFactory', 'instance'), new('JcPathFindingInfoFactory', [])),
        set(sf('JcPathFindingInfoFactory', 'MAX'), 32768)]).

    
jmethod('JcPathFindingInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathFindingInfoFactory', 'instance'))]).

    
jmethod('JcPathFindingInfoFactory', s, jm_initMax, [l_max],
    [nop,
        set(sf('JcPathFindingInfoFactory', 'MAX'), l_max)]).

    
jmethod('JcPathFindingInfoFactory', s, jnew, [],
    [ret(alloc('JcPathFindingInfoFactory', jinit_JcPathFindingInfoFactory, [], false))]).

jmethod('JcPathFindingInfoFactory', i, jinit_JcPathFindingInfoFactory, [],
    [nop,
        do(nv(this, 'JcBasePathFindingInfoFactory', jinit_JcBasePathFindingInfoFactory, [])),
        set(fld(this, f_pathFindingInfo), new('JcPathFindingInfo', [new('JcPathFindingNodeCostInfoFactory', [sf('JcPathFindingInfoFactory', 'MAX')]), new('JcBasicArrayListS', [1]), new('JcBasicArrayListS', [1])])),
        set(fld(this, f_pathFinder), new('JcPathFinder', []))]).

    
jmethod('JcPathFindingInfoFactory', i, jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_mapArray],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcBasePathFindingInfoFactory', jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_mapArray]))], []),
        local(l_pathFindingInfo, new('JcPathFindingInfo', [send(fld(this, f_pathFindingInfo), jm_getPathFindingNodeCostInfoFactoryInterface, []), new('JcBasicArrayListS', [1]), new('JcBasicArrayListS', [1])])),
        do(send(scall('JcRaceTrackRoadsGeographicMapCellHistoryFactory', jm_getInstance, []), jm_init, [])),
        do(send(this, jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray])),
        do(send(fld(this, f_pathFinder), jm_init, [l_geographicMapInterface])),
        do(send(l_pathFindingInfo, jm_setPathFinder, [fld(this, f_pathFinder)])),
        ret(l_pathFindingInfo)]).

    
jmethod('JcPathFindingInfoFactory', i, jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap'))), and(ne(l_pathFindingInfo, null), not(inst(l_pathFindingInfo, 'JcPathFindingInfo')))]), [ret(sup(this, 'JcBasePathFindingInfoFactory', jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray]))], []),
        do(sup(this, 'JcBasePathFindingInfoFactory', jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray])),
        do(send(this, jm_buildPathFindingNodes, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray]))]).

    
jmethod('JcPathFindingInfoFactory', i, jm_buildPathFindingNodesForCellPosition, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition],
    [nop]).

    
jmethod('JcPathFindingInfoFactory', i, jm_buildPathFindingNodes, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [nop,
        local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_totalColumns, send(l_allBinaryTiledLayer, jm_getColumns, [])),
        local(l_totalRows, send(l_allBinaryTiledLayer, jm_getRows, [])),
        for([local(l_column, 0)], cmp(lt, l_column, l_totalColumns), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_totalRows), [do(pre(l_row, i, 1))], [
                do(send(this, jm_buildPathFindingNodesForCellPosition, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_row])]))])])]).

