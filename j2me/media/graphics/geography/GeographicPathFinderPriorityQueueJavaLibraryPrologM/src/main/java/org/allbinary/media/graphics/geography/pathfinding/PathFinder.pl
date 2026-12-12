% Generated Code Do Not Modify

jclass('JcPathFinder', 'JcGeographicPathFinderBase', [], [f_logUtil = null, f_basicArrayListUtil = null, f_mathUtil = null, f_openPriorityQueue = null, f_closedSet = null, f_geographicMapInterface = null, f_costArray = null], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFinder', s, jclinit, [],
    [nop,
        do(scall('JcGeographicPathFinderBase', jclinit, []))]).

jmethod('JcPathFinder', s, jnew, [],
    [ret(alloc('JcPathFinder', jinit_JcPathFinder, [], false))]).

jmethod('JcPathFinder', i, jinit_JcPathFinder, [],
    [do(nv(this, 'JcGeographicPathFinderBase', jinit_JcGeographicPathFinderBase, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_basicArrayListUtil), scall('JcBasicArrayListUtil', jm_getInstance, [])),
        set(fld(this, f_mathUtil), scall('JcMathUtil', jm_getInstance, [])),
        set(fld(this, f_openPriorityQueue), new('JcABPriorityQueue', [])),
        set(fld(this, f_closedSet), new('JcABHashSet', [])),
        set(fld(this, f_geographicMapInterface), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(fld(this, f_costArray), sf('JcPathFindingNodeCost', 'NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY'))]).

    
jmethod('JcPathFinder', i, jm_init, [l_geographicMapInterface],
    [nop,
        set(fld(this, f_geographicMapInterface), l_geographicMapInterface),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        set(fld(this, f_costArray), newarr([send(l_tiledLayer, jm_getColumns, []), send(l_tiledLayer, jm_getRows, [])], null)),
        local(l_basicGeographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_node, null),
        local(l_sizeX, alen(fld(this, f_costArray))),
        local(l_sizeY, alen(idx(fld(this, f_costArray), 0))),
        for([local(l_column, 0)], cmp(lt, l_column, l_sizeX), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_sizeY), [do(pre(l_row, i, 1))], [
                local(l_geographicMapCellType, send(l_geographicMapInterface, jm_getCellTypeAt, [send(l_basicGeographicMapCellPositionFactory, jm_getAt, [l_column, l_row])])),
                local(l_raceTrackGeographicMapCellType, l_geographicMapCellType),
                set(l_node, new('JcPathFindingNodeCost', [fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT), send(l_basicGeographicMapCellPositionFactory, jm_getAt, [l_column, l_row]), new('JcPathFindingNodeCostInfo', [conv(l, send(l_raceTrackGeographicMapCellType, jm_getTravelCost, [])), conv(l, neg(i, 1))])])),
                set(idx(idx(fld(this, f_costArray), l_column), l_row), l_node)])])]).

    
jmethod('JcPathFinder', i, jm_searchTotalPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcGeographicPathFinderBase', jm_searchTotalPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths]))], []),
        try([
            ret(send(this, jm_search, [send(l_startPathFindingNodeList, jm_get, [0]), send(l_endPathFindingNodeList, jm_get, [0])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "search", l_e])),
            ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))])], none)]).

    
jmethod('JcPathFinder', i, jm_searchTotalPathN, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_multipassState, null), not(inst(l_multipassState, 'JcMultipassState')))]), [ret(sup(this, 'JcGeographicPathFinderBase', jm_searchTotalPathN, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState]))], []),
        if(eq(fld(l_multipassState, f_step), 0), [
            do(pre(fld(l_multipassState, f_step), i, 1))], [
            if(eq(fld(l_multipassState, f_step), 1), [
            do(send(this, jm_searchStart, [send(l_startPathFindingNodeList, jm_get, [0]), send(l_endPathFindingNodeList, jm_get, [0]), l_multipassState]))], [
            if(eq(fld(l_multipassState, f_step), 2), [
            ret(send(this, jm_searchN, [send(l_startPathFindingNodeList, jm_get, [0]), send(l_endPathFindingNodeList, jm_get, [0]), l_multipassState]))], [])])]),
        ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))]).

    
jmethod('JcPathFinder', i, jm_search, [l_startPathFindingNode, l_endPathFindingNode],
    [nop,
        local(l_list, send(this, jm_findPath, [fld(l_startPathFindingNode, f_geographicMapCellPosition), fld(l_endPathFindingNode, f_geographicMapCellPosition)])),
        local(l_pathList, new('JcBasicArrayListD', [])),
        do(send(l_pathList, jm_add, [l_list])),
        ret(l_pathList)]).

    
jmethod('JcPathFinder', i, jm_searchStart, [l_startPathFindingNode, l_endPathFindingNode, l_multipassState],
    [nop,
        do(send(this, jm_findPathStart, [fld(l_startPathFindingNode, f_geographicMapCellPosition), fld(l_endPathFindingNode, f_geographicMapCellPosition), l_multipassState]))]).

    
jmethod('JcPathFinder', i, jm_searchN, [l_startPathFindingNode, l_endPathFindingNode, l_multipassState],
    [nop,
        local(l_list, send(this, jm_findPathEnd, [fld(l_startPathFindingNode, f_geographicMapCellPosition), fld(l_endPathFindingNode, f_geographicMapCellPosition), l_multipassState])),
        if(eq(l_list, null), [
            ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], []),
        local(l_pathList, new('JcBasicArrayListD', [])),
        do(send(l_pathList, jm_add, [l_list])),
        set(fld(l_multipassState, f_iteration), 0),
        set(fld(l_multipassState, f_step), 0),
        ret(l_pathList)]).

    
jmethod('JcPathFinder', i, jm_findPath, [l_start, l_target],
    [nop,
        do(send(fld(this, f_openPriorityQueue), jm_clear, [])),
        do(send(fld(this, f_closedSet), jm_clear, [])),
        local(l_discoveryCalculation, 0),
        local(l_node, null),
        local(l_targetColumn, send(l_target, jm_getColumn, [])),
        local(l_targetRow, send(l_target, jm_getRow, [])),
        local(l_sizeX, alen(fld(this, f_costArray))),
        local(l_sizeY, alen(idx(fld(this, f_costArray), 0))),
        for([local(l_column, 0)], cmp(lt, l_column, l_sizeX), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_sizeY), [do(pre(l_row, i, 1))], [
                set(l_discoveryCalculation, bin(l, add, conv(l, send(fld(this, f_mathUtil), jm_abs, [bin(i, sub, l_column, l_targetColumn)])), conv(l, send(fld(this, f_mathUtil), jm_abs, [bin(i, sub, l_row, l_targetRow)])))),
                set(l_node, idx(idx(fld(this, f_costArray), l_column), l_row)),
                set(fld(fld(l_node, f_pathFindingNodeCostInfoP), f_totalCostP), 0),
                set(fld(fld(l_node, f_pathFindingNodeCostInfoP), f_costToEndP), l_discoveryCalculation)])]),
        local(l_startNode, idx(idx(fld(this, f_costArray), send(l_start, jm_getColumn, [])), send(l_start, jm_getRow, []))),
        do(send(fld(this, f_openPriorityQueue), jm_add, [l_startNode])),
        local(l_geographicMapInterface, fld(this, f_geographicMapInterface)),
        local(l_basicGeographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_targetNode, idx(idx(fld(this, f_costArray), send(l_target, jm_getColumn, [])), send(l_target, jm_getRow, []))),
        local(l_current, null),
        dowhile([
            set(l_current, send(fld(this, f_openPriorityQueue), jm_poll, [])),
            do(send(fld(this, f_closedSet), jm_add, [l_current])),
            if(send(l_current, jm_equals, [l_targetNode]), [
                ret(send(this, jm_extractPath, [l_start, l_current]))], []),
            local(l_neighbor, null),
            local(l_neighborInfo, null),
            local(l_calculatedCost, 0),
            for([local(l_column, bin(i, sub, send(fld(l_current, f_geographicMapCellPosition), jm_getColumn, []), 1))], cmp(lt, l_column, bin(i, add, send(fld(l_current, f_geographicMapCellPosition), jm_getColumn, []), 2)), [do(pre(l_column, i, 1))], [
                for([local(l_row, bin(i, sub, send(fld(l_current, f_geographicMapCellPosition), jm_getRow, []), 1))], cmp(lt, l_row, bin(i, add, send(fld(l_current, f_geographicMapCellPosition), jm_getRow, []), 2)), [do(pre(l_row, i, 1))], [
                    if(and(and(and(and(cmp(gt, l_column, 0), cmp(gt, l_row, 0)), cmp(lt, l_column, send(l_allBinaryTiledLayer, jm_getColumns, []))), cmp(lt, l_row, send(l_allBinaryTiledLayer, jm_getRows, []))), send(l_geographicMapInterface, jm_isOnMap, [send(l_basicGeographicMapCellPositionFactory, jm_getAt, [l_column, l_row])])), [
                        set(l_neighbor, idx(idx(fld(this, f_costArray), l_column), l_row)),
                        if(send(fld(this, f_closedSet), jm_contains, [l_neighbor]), [
                            continue], []),
                        set(l_neighborInfo, fld(l_neighbor, f_pathFindingNodeCostInfoP)),
                        set(l_calculatedCost, bin(l, add, bin(l, add, fld(l_neighborInfo, f_costToEndP), fld(l_neighborInfo, f_costFromStartP)), fld(fld(l_current, f_pathFindingNodeCostInfoP), f_totalCostP))),
                        if(or(cmp(lt, l_calculatedCost, fld(l_neighborInfo, f_totalCostP)), not(send(fld(this, f_openPriorityQueue), jm_contains, [l_neighbor]))), [
                            set(fld(l_neighborInfo, f_totalCostP), l_calculatedCost),
                            set(fld(l_neighbor, f_parent), l_current),
                            if(not(send(fld(this, f_openPriorityQueue), jm_contains, [l_neighbor])), [
                                if(send(l_geographicMapInterface, jm_isOfFourDirections, [fld(l_current, f_geographicMapCellPosition), fld(l_neighbor, f_geographicMapCellPosition)]), [
                                    do(send(fld(this, f_openPriorityQueue), jm_add, [l_neighbor]))], [])], [])], [])], [])])])], not(send(fld(this, f_openPriorityQueue), jm_isEmpty, []))),
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathFinder', i, jm_findPathStart, [l_start, l_target, l_multipassState],
    [nop,
        do(send(fld(this, f_openPriorityQueue), jm_clear, [])),
        do(send(fld(this, f_closedSet), jm_clear, [])),
        local(l_discoveryCalculation, 0),
        local(l_node, null),
        local(l_targetColumn, send(l_target, jm_getColumn, [])),
        local(l_targetRow, send(l_target, jm_getRow, [])),
        local(l_sizeX, alen(fld(this, f_costArray))),
        local(l_sizeY, alen(idx(fld(this, f_costArray), 0))),
        for([local(l_column, 0)], cmp(lt, l_column, l_sizeX), [do(pre(l_column, i, 1))], [
            for([local(l_row, 0)], cmp(lt, l_row, l_sizeY), [do(pre(l_row, i, 1))], [
                set(l_discoveryCalculation, bin(l, add, conv(l, send(fld(this, f_mathUtil), jm_abs, [bin(i, sub, l_column, l_targetColumn)])), conv(l, send(fld(this, f_mathUtil), jm_abs, [bin(i, sub, l_row, l_targetRow)])))),
                set(l_node, idx(idx(fld(this, f_costArray), l_column), l_row)),
                set(fld(fld(l_node, f_pathFindingNodeCostInfoP), f_totalCostP), 0),
                set(fld(fld(l_node, f_pathFindingNodeCostInfoP), f_costToEndP), l_discoveryCalculation)])]),
        local(l_startNode, idx(idx(fld(this, f_costArray), send(l_start, jm_getColumn, [])), send(l_start, jm_getRow, []))),
        do(send(fld(this, f_openPriorityQueue), jm_add, [l_startNode])),
        do(pre(fld(l_multipassState, f_step), i, 1))]).

    
jmethod('JcPathFinder', i, jm_findPathEnd, [l_start, l_target, l_multipassState],
    [nop,
        local(l_geographicMapInterface, fld(this, f_geographicMapInterface)),
        local(l_basicGeographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_targetNode, idx(idx(fld(this, f_costArray), send(l_target, jm_getColumn, [])), send(l_target, jm_getRow, []))),
        local(l_current, null),
        local(l_total, 0),
        dowhile([
            set(l_current, send(fld(this, f_openPriorityQueue), jm_poll, [])),
            do(send(fld(this, f_closedSet), jm_add, [l_current])),
            if(send(l_current, jm_equals, [l_targetNode]), [
                ret(send(this, jm_extractPath, [l_start, l_current]))], []),
            local(l_neighbor, null),
            local(l_neighborInfo, null),
            local(l_calculatedCost, 0),
            for([local(l_column, bin(i, sub, send(fld(l_current, f_geographicMapCellPosition), jm_getColumn, []), 1))], cmp(lt, l_column, bin(i, add, send(fld(l_current, f_geographicMapCellPosition), jm_getColumn, []), 2)), [do(pre(l_column, i, 1))], [
                for([local(l_row, bin(i, sub, send(fld(l_current, f_geographicMapCellPosition), jm_getRow, []), 1))], cmp(lt, l_row, bin(i, add, send(fld(l_current, f_geographicMapCellPosition), jm_getRow, []), 2)), [do(pre(l_row, i, 1))], [
                    if(and(and(and(and(cmp(gt, l_column, 0), cmp(gt, l_row, 0)), cmp(lt, l_column, send(l_allBinaryTiledLayer, jm_getColumns, []))), cmp(lt, l_row, send(l_allBinaryTiledLayer, jm_getRows, []))), send(l_geographicMapInterface, jm_isOnMap, [send(l_basicGeographicMapCellPositionFactory, jm_getAt, [l_column, l_row])])), [
                        set(l_neighbor, idx(idx(fld(this, f_costArray), l_column), l_row)),
                        if(send(fld(this, f_closedSet), jm_contains, [l_neighbor]), [
                            continue], []),
                        set(l_neighborInfo, fld(l_neighbor, f_pathFindingNodeCostInfoP)),
                        set(l_calculatedCost, bin(l, add, bin(l, add, fld(l_neighborInfo, f_costToEndP), fld(l_neighborInfo, f_costFromStartP)), fld(fld(l_current, f_pathFindingNodeCostInfoP), f_totalCostP))),
                        if(or(cmp(lt, l_calculatedCost, fld(l_neighborInfo, f_totalCostP)), not(send(fld(this, f_openPriorityQueue), jm_contains, [l_neighbor]))), [
                            set(fld(l_neighborInfo, f_totalCostP), l_calculatedCost),
                            set(fld(l_neighbor, f_parent), l_current),
                            if(not(send(fld(this, f_openPriorityQueue), jm_contains, [l_neighbor])), [
                                if(send(l_geographicMapInterface, jm_isOfFourDirections, [fld(l_current, f_geographicMapCellPosition), fld(l_neighbor, f_geographicMapCellPosition)]), [
                                    do(send(fld(this, f_openPriorityQueue), jm_add, [l_neighbor]))], [])], [])], [])], [])])]),
            do(pre(l_total, i, 1)),
            if(cmp(gt, l_total, 10), [
                ret(send(fld(this, f_basicArrayListUtil), jm_getImmutableInstance, []))], [])], not(send(fld(this, f_openPriorityQueue), jm_isEmpty, []))),
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathFinder', i, jm_extractPath, [l_start, l_current],
    [nop,
        local(l_path, new('JcBasicArrayListD', [])),
        while(ne(fld(l_current, f_parent), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            do(send(l_path, jm_add, [fld(l_current, f_geographicMapCellPosition)])),
            set(l_current, fld(l_current, f_parent))]),
        do(send(l_path, jm_add, [l_start])),
        do(send(fld(this, f_basicArrayListUtil), jm_reverse, [l_path])),
        ret(l_path)]).

