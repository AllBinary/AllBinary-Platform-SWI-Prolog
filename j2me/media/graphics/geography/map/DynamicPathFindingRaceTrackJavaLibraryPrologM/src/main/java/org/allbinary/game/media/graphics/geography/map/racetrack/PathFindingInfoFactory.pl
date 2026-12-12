% Generated Code Do Not Modify

jclass('JcPathFindingInfoFactory', 'JcBasePathFindingInfoFactory', [], [f_MAX_DIRECTIONS = 0, f_pathFindingInfo = null, f_basicGeographicMapGraph = null, f_basicGeographicMapPathFinder = null, f_pathFinderGraphVisitorFactoryInterface = null], ['instance' = null], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcPathFindingInfoFactory', s, jclinit, [],
    [nop,
        do(scall('JcBasePathFindingInfoFactory', jclinit, []))]).

    
jmethod('JcPathFindingInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathFindingInfoFactory', 'instance'))]).

    
jmethod('JcPathFindingInfoFactory', s, jm_initMax, [l_max],
    [nop,
        set(sf('JcPathFindingInfoFactory', 'instance'), new('JcPathFindingInfoFactory', [new('JcSimplePathFinderGraphVisitorFactory', [1, 1, sf('JcInteger', 'MAX_VALUE')]), l_max]))]).

    
jmethod('JcPathFindingInfoFactory', s, jnew, [l_pathFinderGraphVisitorFactoryInterface, l_max],
    [ret(alloc('JcPathFindingInfoFactory', jinit_JcPathFindingInfoFactory, [l_pathFinderGraphVisitorFactoryInterface, l_max], false))]).

jmethod('JcPathFindingInfoFactory', i, jinit_JcPathFindingInfoFactory, [l_pathFinderGraphVisitorFactoryInterface, l_max],
    [nop,
        do(nv(this, 'JcBasePathFindingInfoFactory', jinit_JcBasePathFindingInfoFactory, [])),
        set(fld(this, f_MAX_DIRECTIONS), 4),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(scall('JcPreLogUtil', jm_put, ["Using Dynamic Path Finding", this, fld(l_commonStrings, f_GET_INSTANCE)])),
        set(fld(this, f_basicGeographicMapPathFinder), new('JcBasicGeographicMapPathFinder', [l_max])),
        set(fld(this, f_pathFindingInfo), new('JcPathFindingInfo', [new('JcPathFindingNodeCostInfoFactory', [l_max]), new('JcBasicArrayListS', [1]), new('JcBasicArrayListS', [1])])),
        set(fld(this, f_basicGeographicMapGraph), new('JcBasicGeographicMapGraph', [send(fld(this, f_pathFindingInfo), jm_getPathFindingNodeCostInfoFactoryInterface, [])])),
        set(fld(this, f_pathFinderGraphVisitorFactoryInterface), l_pathFinderGraphVisitorFactoryInterface)]).

    
jmethod('JcPathFindingInfoFactory', i, jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_mapArray],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcBasePathFindingInfoFactory', jm_getInstancePathFindingInfo, [l_geographicMapInterface, l_mapArray]))], []),
        local(l_pathFindingInfo, new('JcPathFindingInfo', [send(fld(this, f_pathFindingInfo), jm_getPathFindingNodeCostInfoFactoryInterface, []), new('JcBasicArrayListS', [1]), new('JcBasicArrayListS', [1])])),
        do(send(scall('JcRaceTrackRoadsGeographicMapCellHistoryFactory', jm_getInstance, []), jm_init, [])),
        do(send(this, jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray])),
        do(send(fld(this, f_basicGeographicMapPathFinder), jm_init, [l_geographicMapInterface, fld(this, f_basicGeographicMapGraph), send(fld(this, f_pathFinderGraphVisitorFactoryInterface), jm_getInstance, [l_geographicMapInterface])])),
        do(send(l_pathFindingInfo, jm_setPathFinder, [fld(this, f_basicGeographicMapPathFinder)])),
        ret(l_pathFindingInfo)]).

    
jmethod('JcPathFindingInfoFactory', i, jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap'))), and(ne(l_pathFindingInfo, null), not(inst(l_pathFindingInfo, 'JcPathFindingInfo')))]), [ret(sup(this, 'JcBasePathFindingInfoFactory', jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray]))], []),
        do(sup(this, 'JcBasePathFindingInfoFactory', jm_init, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray])),
        do(send(this, jm_buildPathFindingNodes, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray]))]).

    
jmethod('JcPathFindingInfoFactory', i, jm_buildPathFindingNodesForCellPosition, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray, l_cellPosition],
    [nop,
        local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_cellTypeId, idx(idx(l_mapArray, send(l_cellPosition, jm_getRow, [])), send(l_cellPosition, jm_getColumn, []))),
        local(l_geographicMapCellType, send(scall('JcGeographicMapCellTypeFactory', jm_getInstance, []), jm_get, [send(l_geographicMapInterface, jm_getCellTypeFromMapCellTypeInt, [l_cellTypeId])])),
        local(l_raceTrackGeographicMapCellType, l_geographicMapCellType),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_pathFindingNodeCostInfoFactoryInterface, send(l_pathFindingInfo, jm_getPathFindingNodeCostInfoFactoryInterface, [])),
        local(l_basicGeographicMapUtil, scall('JcBasicGeographicMapUtil', jm_getInstance, [])),
        local(l_row, 0),
        local(l_column, 0),
        local(l_goingToGeographicMapCellPosition, null),
        local(l_costFromStart, 0),
        local(l_costToEnd, 0),
        for([local(l_index, 0)], cmp(lt, l_index, fld(this, f_MAX_DIRECTIONS)), [do(pre(l_index, i, 1))], [
            set(l_row, send(l_basicGeographicMapUtil, jm_getBorderingRow, [l_index, l_cellPosition])),
            set(l_column, send(l_basicGeographicMapUtil, jm_getBorderingColumn, [l_index, l_cellPosition])),
            if(and(and(and(cmp(lt, l_row, send(l_allBinaryTiledLayer, jm_getRows, [])), cmp(lt, l_column, send(l_allBinaryTiledLayer, jm_getColumns, []))), cmp(ge, l_row, 0)), cmp(ge, l_column, 0)), [
                set(l_goingToGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_row])),
                set(l_costFromStart, send(l_raceTrackGeographicMapCellType, jm_getTravelCost, [])),
                set(l_costToEnd, l_costFromStart),
                do(send(l_pathFindingNodeCostInfoFactoryInterface, jm_create, [l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_cellPosition, l_costFromStart, l_costToEnd]))], [])])]).

    
jmethod('JcPathFindingInfoFactory', i, jm_buildPathFindingNodes, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray],
    [nop,
        local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_totalColumns, send(l_allBinaryTiledLayer, jm_getColumns, [])),
        local(l_totalRows, send(l_allBinaryTiledLayer, jm_getRows, [])),
        for([local(l_column, 0)], cmp(lt, l_column, l_totalColumns), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_totalRows), [do(pre(l_row, i, 1))], [
                do(send(this, jm_buildPathFindingNodesForCellPosition, [l_geographicMapInterface, l_pathFindingInfo, l_mapArray, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_row])]))])])]).

