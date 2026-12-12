% Generated Code Do Not Modify

jclass('JcPathFindingNodeCostInfoData', 'JObject', [], [f_MAX_TOTAL_COST = 0, f_MAX_NODE_COST = 0], ['instance' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNodeCostInfoData', s, jclinit, [],
    [nop,
        set(sf('JcPathFindingNodeCostInfoData', 'instance'), new('JcPathFindingNodeCostInfoData', []))]).

    
jmethod('JcPathFindingNodeCostInfoData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathFindingNodeCostInfoData', 'instance'))]).

    
jmethod('JcPathFindingNodeCostInfoData', s, jnew, [],
    [ret(alloc('JcPathFindingNodeCostInfoData', jinit_JcPathFindingNodeCostInfoData, [], false))]).

jmethod('JcPathFindingNodeCostInfoData', i, jinit_JcPathFindingNodeCostInfoData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MAX_TOTAL_COST), sf('JcInteger', 'MAX_VALUE')),
        set(fld(this, f_MAX_NODE_COST), bin(i, div, sf('JcInteger', 'MAX_VALUE'), 10000))]).

