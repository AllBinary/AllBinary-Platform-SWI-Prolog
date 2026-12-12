% Generated Code Do Not Modify

jclass('JcPathFinderGraphHackVisitor', 'JcBasePathFinderGraphVisitor', [], [f_logUtil = null], [], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcPathFinderGraphHackVisitor', s, jclinit, [],
    [nop,
        do(scall('JcBasePathFinderGraphVisitor', jclinit, []))]).

    
jmethod('JcPathFinderGraphHackVisitor', s, jnew, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [ret(alloc('JcPathFinderGraphHackVisitor', jinit_JcPathFinderGraphHackVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight], false))]).

jmethod('JcPathFinderGraphHackVisitor', i, jinit_JcPathFinderGraphHackVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [nop,
        do(nv(this, 'JcBasePathFinderGraphVisitor', jinit_JcBasePathFinderGraphVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcBasePathFinderGraphVisitor', jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList]))], []),
        do(send(this, jm_fixStart, [l_graph, l_startPathFindingNodeList])),
        do(send(this, jm_fixEnd, [l_graph, l_endPathFindingNodeList])),
        do(send(this, jm_fixOverPassEdges, [l_graph]))]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixStart, [l_graph, l_startPathFindingNodeList],
    [nop,
        local(l_geographicMapCellPositionFactory, send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellPositionFactory, [])),
        local(l_tiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        for([local(l_index, bin(i, sub, send(l_startPathFindingNodeList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_startPathFindingNode, send(l_startPathFindingNodeList, jm_get, [l_index])),
            local(l_geographicMapCellPosition, fld(l_startPathFindingNode, f_geographicMapCellPosition)),
            local(l_column, send(l_geographicMapCellPosition, jm_getColumn, [])),
            local(l_row, send(l_geographicMapCellPosition, jm_getRow, [])),
            local(l_nextRow, bin(i, add, l_row, 1)),
            if(send(l_tiledLayer, jm_isOnTileLayer, [l_column, l_nextRow]), [
                local(l_geographicMapCellPositionNeighbor, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_nextRow])),
                do(send(l_graph, jm_removeEdge, [l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor]))], [])])]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixEnd, [l_graph, l_endPathFindingNodeList],
    [nop,
        local(l_geographicMapCellPositionFactory, send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellPositionFactory, [])),
        local(l_tiledLayer, send(fld(this, f_geographicMapInterface), jm_getAllBinaryTiledLayer, [])),
        for([local(l_index, bin(i, sub, send(l_endPathFindingNodeList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_endPathFindingNode, send(l_endPathFindingNodeList, jm_get, [l_index])),
            local(l_geographicMapCellPosition, fld(l_endPathFindingNode, f_geographicMapCellPosition)),
            do(send(l_graph, jm_addVertex, [l_geographicMapCellPosition])),
            local(l_column, send(l_geographicMapCellPosition, jm_getColumn, [])),
            local(l_row, send(l_geographicMapCellPosition, jm_getRow, [])),
            local(l_nextRow, bin(i, add, l_row, 1)),
            if(send(l_tiledLayer, jm_isOnTileLayer, [l_column, l_nextRow]), [
                local(l_geographicMapCellPositionNeighbor, send(l_geographicMapCellPositionFactory, jm_getAt, [l_column, l_nextRow])),
                do(send(l_graph, jm_addEdge, [l_geographicMapCellPosition, l_geographicMapCellPositionNeighbor]))], [])])]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixOverPassEdges, [l_graph],
    [nop,
        local(l_geographicMapCellPositionFactory, send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellPositionFactory, [])),
        local(l_raceTrackGeographicMap, fld(this, f_geographicMapInterface)),
        local(l_CellPositionArray, send(send(l_raceTrackGeographicMap, jm_getRaceTrackData, []), jm_getOverPassGeographicMapCellPositionArray, [])),
        for([local(l_index, bin(i, sub, alen(l_CellPositionArray), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_overPassGeographicMapCellPosition, idx(l_CellPositionArray, l_index)),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str("Fixing Over Pass: "), str(send(l_overPassGeographicMapCellPosition, jm_getColumn, [])))), str(", "))), str(send(l_overPassGeographicMapCellPosition, jm_getRow, []))), this, "fixOverPassEdges"])),
            local(l_underPassGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [send(l_overPassGeographicMapCellPosition, jm_getColumn, []), send(l_overPassGeographicMapCellPosition, jm_getRow, [])])),
            local(l_rightUnderPassGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, add, send(l_overPassGeographicMapCellPosition, jm_getColumn, []), 1), send(l_overPassGeographicMapCellPosition, jm_getRow, [])])),
            local(l_leftUnderPassGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [bin(i, sub, send(l_overPassGeographicMapCellPosition, jm_getColumn, []), 1), send(l_overPassGeographicMapCellPosition, jm_getRow, [])])),
            do(send(l_graph, jm_removeEdge, [l_underPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition])),
            do(send(l_graph, jm_removeEdge, [l_underPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition])),
            do(send(l_graph, jm_addVertex, [l_overPassGeographicMapCellPosition])),
            do(send(l_graph, jm_addEdge, [l_overPassGeographicMapCellPosition, l_rightUnderPassGeographicMapCellPosition])),
            do(send(l_graph, jm_addEdge, [l_overPassGeographicMapCellPosition, l_leftUnderPassGeographicMapCellPosition]))])]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_pathList, null), not(inst(l_pathList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcBasePathFinderGraphVisitor', jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList]))], []),
        for([local(l_index, bin(i, sub, send(l_startPathFindingNodeList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_endPathFindingNode, send(l_endPathFindingNodeList, jm_get, [l_index])),
            local(l_startPathFindingNode, send(l_startPathFindingNodeList, jm_get, [l_index])),
            if(send(scall('JcBasicGeographicMapUtil', jm_getInstance, []), jm_isSameCellPosition, [fld(l_startPathFindingNode, f_geographicMapCellPosition), fld(l_endPathFindingNode, f_geographicMapCellPosition)]), [
                if(send(l_pathList, jm_remove, [fld(l_endPathFindingNode, f_geographicMapCellPosition)]), [
                    do(send(l_pathList, jm_remove, [fld(l_startPathFindingNode, f_geographicMapCellPosition)])),
                    do(send(l_pathList, jm_addAt, [0, fld(l_startPathFindingNode, f_geographicMapCellPosition)]))], [])], [])]),
        do(send(this, jm_removeOverPassEdges, [l_pathList]))]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_removeOverPassEdges, [l_pathList],
    [nop,
        local(l_geographicMapCellPositionFactory, send(fld(this, f_geographicMapInterface), jm_getGeographicMapCellPositionFactory, [])),
        local(l_raceTrackGeographicMap, fld(this, f_geographicMapInterface)),
        local(l_CellPositionArray, send(send(l_raceTrackGeographicMap, jm_getRaceTrackData, []), jm_getOverPassGeographicMapCellPositionArray, [])),
        for([local(l_index, bin(i, sub, alen(l_CellPositionArray), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_overPassGeographicMapCellPosition, idx(l_CellPositionArray, l_index)),
            local(l_underPassGeographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [send(l_overPassGeographicMapCellPosition, jm_getColumn, []), send(l_overPassGeographicMapCellPosition, jm_getRow, [])])),
            local(l_indexOf, send(l_pathList, jm_indexOf, [l_overPassGeographicMapCellPosition])),
            if(ne(l_indexOf, neg(i, 1)), [
                do(send(l_pathList, jm_set, [l_indexOf, l_underPassGeographicMapCellPosition]))], [])])]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_isValid, [l_graphPath],
    [nop,
        if(any([and(ne(l_graphPath, null), not(inst(l_graphPath, 'JcGraphPath')))]), [ret(sup(this, 'JcBasePathFinderGraphVisitor', jm_isValid, [l_graphPath]))], []),
        if(and(and(cmp(gt, send(send(l_graphPath, jm_getEdgeList, []), jm_size, []), fld(this, f_edgeMinimum)), cmp(lt, send(l_graphPath, jm_getWeight, []), fld(this, f_maxPathWeight))), cmp(gt, send(l_graphPath, jm_getWeight, []), fld(this, f_minPathWeight))), [
            ret(true)], [
            ret(false)])]).

