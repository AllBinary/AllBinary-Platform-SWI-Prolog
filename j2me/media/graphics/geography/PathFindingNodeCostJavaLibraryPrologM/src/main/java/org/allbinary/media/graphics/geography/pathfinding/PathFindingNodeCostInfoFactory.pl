% Generated Code Do Not Modify

jclass('JcPathFindingNodeCostInfoFactory', 'JcPathFindingNodeCostInfoFactoryBase', [], [f_pathFindingNodeCostInfoAdjacencyList = null], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNodeCostInfoFactory', s, jclinit, [],
    [nop,
        do(scall('JcPathFindingNodeCostInfoFactoryBase', jclinit, []))]).

    
jmethod('JcPathFindingNodeCostInfoFactory', s, jnew, [l_max],
    [ret(alloc('JcPathFindingNodeCostInfoFactory', jinit_JcPathFindingNodeCostInfoFactory, [l_max], false))]).

jmethod('JcPathFindingNodeCostInfoFactory', i, jinit_JcPathFindingNodeCostInfoFactory, [l_max],
    [nop,
        do(nv(this, 'JcPathFindingNodeCostInfoFactoryBase', jinit_JcPathFindingNodeCostInfoFactoryBase, [])),
        set(fld(this, f_pathFindingNodeCostInfoAdjacencyList), newarr([l_max, l_max], null))]).

    
jmethod('JcPathFindingNodeCostInfoFactory', i, jm_create, [l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap'))), and(ne(l_goingToGeographicMapCellPosition, null), not(inst(l_goingToGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcPathFindingNodeCostInfoFactoryBase', jm_create, [l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd]))], []),
        do(send(this, jm_getInstance, [l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd]))]).

    
jmethod('JcPathFindingNodeCostInfoFactory', i, jm_getInstance, [l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd],
    [nop,
        local(l_pathFindingNodeCostInfo, send(this, jm_getInstance, [l_goingToGeographicMapCellPosition, l_geographicMapCellPosition])),
        if(eq(l_pathFindingNodeCostInfo, null), [
            set(l_pathFindingNodeCostInfo, new('JcPathFindingNodeCostInfo', [l_costFromStart, l_costToEnd])),
            do(send(l_pathFindingNodeCostInfo, jm_setCalculatedTotalCost, [])),
            set(idx(idx(fld(this, f_pathFindingNodeCostInfoAdjacencyList), send(l_geographicMapCellPosition, jm_getId, [])), send(l_goingToGeographicMapCellPosition, jm_getId, [])), l_pathFindingNodeCostInfo)], [
            do(send(l_pathFindingNodeCostInfo, jm_setCostFromStart, [l_costFromStart])),
            do(send(l_pathFindingNodeCostInfo, jm_setCostToEnd, [l_costToEnd])),
            do(send(l_pathFindingNodeCostInfo, jm_setCalculatedTotalCost, []))]),
        ret(l_pathFindingNodeCostInfo)]).

    
jmethod('JcPathFindingNodeCostInfoFactory', i, jm_getInstance, [l_goingToFromGeographicMapCellPosition, l_geographicMapCellPosition],
    [nop,
        ret(idx(idx(fld(this, f_pathFindingNodeCostInfoAdjacencyList), send(l_geographicMapCellPosition, jm_getId, [])), send(l_goingToFromGeographicMapCellPosition, jm_getId, [])))]).

    
jmethod('JcPathFindingNodeCostInfoFactory', i, jm_getTotalCost, [l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap'))), and(ne(l_comingFromGeographicMapCellPosition, null), not(inst(l_comingFromGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcPathFindingNodeCostInfoFactoryBase', jm_getTotalCost, [l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition]))], []),
        ret(fld(send(this, jm_getInstance, [l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition]), f_totalCostP))]).

