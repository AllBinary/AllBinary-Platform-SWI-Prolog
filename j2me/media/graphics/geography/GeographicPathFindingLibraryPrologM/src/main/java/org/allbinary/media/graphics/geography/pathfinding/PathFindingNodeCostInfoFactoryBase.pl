% Generated Code Do Not Modify

jclass('JcPathFindingNodeCostInfoFactoryBase', 'JObject', ['JcPathFindingNodeCostInfoFactoryBaseInterface'], [], ['NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNodeCostInfoFactoryBase', s, jclinit, [],
    [nop,
        set(sf('JcPathFindingNodeCostInfoFactoryBase', 'NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE'), new('JcPathFindingNodeCostInfoFactoryBase', []))]).

jmethod('JcPathFindingNodeCostInfoFactoryBase', s, jnew, [],
    [ret(alloc('JcPathFindingNodeCostInfoFactoryBase', jinit_JcPathFindingNodeCostInfoFactoryBase, [], false))]).

jmethod('JcPathFindingNodeCostInfoFactoryBase', i, jinit_JcPathFindingNodeCostInfoFactoryBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPathFindingNodeCostInfoFactoryBase', i, jm_create, [l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition, l_costFromStart, l_costToEnd],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathFindingNodeCostInfoFactoryBase', i, jm_getTotalCost, [l_geographicMapInterface, l_comingFromGeographicMapCellPosition, l_geographicMapCellPosition],
    [nop,
        throw(new('JcRuntimeException', []))]).

