% Generated Code Do Not Modify

jclass('JcPathFindingNodeCostInfoFactory', 'JcPathFindingNodeCostInfoFactoryBase', [], [], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNodeCostInfoFactory', s, jclinit, [],
    [nop,
        do(scall('JcPathFindingNodeCostInfoFactoryBase', jclinit, []))]).

    
jmethod('JcPathFindingNodeCostInfoFactory', s, jnew, [l_max],
    [ret(alloc('JcPathFindingNodeCostInfoFactory', jinit_JcPathFindingNodeCostInfoFactory, [l_max], false))]).

jmethod('JcPathFindingNodeCostInfoFactory', i, jinit_JcPathFindingNodeCostInfoFactory, [l_max],
    [nop,
        do(nv(this, 'JcPathFindingNodeCostInfoFactoryBase', jinit_JcPathFindingNodeCostInfoFactoryBase, []))]).

    
jmethod('JcPathFindingNodeCostInfoFactory', i, jm_create, [l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap'))), and(ne(l_goingToGeographicMapCellPosition, null), not(inst(l_goingToGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcPathFindingNodeCostInfoFactoryBase', jm_create, [l_geographicMapInterface, l_goingToGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd]))], [])]).

    
jmethod('JcPathFindingNodeCostInfoFactory', i, jm_getTotalCost, [l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap'))), and(ne(l_comingFromGeographicMapCellPosition, null), not(inst(l_comingFromGeographicMapCellPosition, 'JcGeographicMapCellPosition'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcPathFindingNodeCostInfoFactoryBase', jm_getTotalCost, [l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition]))], []),
        local(l_geographicMapCellType, send(l_geographicMapInterface, jm_getCellTypeAt, [l_comingFromGeographicMapCellPosition])),
        local(l_geographicMapCellType2, send(l_geographicMapInterface, jm_getCellTypeAt, [l_geographicMapCellPosition])),
        local(l_raceTrackGeographicMapCellType, l_geographicMapCellType),
        local(l_raceTrackGeographicMapCellType2, l_geographicMapCellType2),
        ret(bin(l, add, conv(l, send(l_raceTrackGeographicMapCellType, jm_getTravelCost, [])), conv(l, send(l_raceTrackGeographicMapCellType2, jm_getTravelCost, []))))]).

