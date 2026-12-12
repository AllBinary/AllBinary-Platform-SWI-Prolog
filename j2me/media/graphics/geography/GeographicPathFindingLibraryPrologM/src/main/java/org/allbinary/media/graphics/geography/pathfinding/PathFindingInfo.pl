% Generated Code Do Not Modify

jclass('JcPathFindingInfo', 'JObject', ['JcPathFindingInfoInterface'], [f_pathFinder = null, f_startPathFindingNodeList = null, f_endPathFindingNodeList = null, f_pathFindingNodeCostInfoFactoryInterface = null], ['NULL_PATH_FINDING_INFO' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingInfo', s, jclinit, [],
    [nop,
        set(sf('JcPathFindingInfo', 'NULL_PATH_FINDING_INFO'), new('JcPathFindingInfo', [sf('JcPathFindingNodeCostInfoFactoryBase', 'NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE'), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, []), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])]))]).

    
jmethod('JcPathFindingInfo', s, jnew, [l_pathFindingNodeCostInfoFactoryInterface, l_startPathFindingNodeList, l_endPathFindingNodeList],
    [ret(alloc('JcPathFindingInfo', jinit_JcPathFindingInfo, [l_pathFindingNodeCostInfoFactoryInterface, l_startPathFindingNodeList, l_endPathFindingNodeList], false))]).

jmethod('JcPathFindingInfo', i, jinit_JcPathFindingInfo, [l_pathFindingNodeCostInfoFactoryInterface, l_startPathFindingNodeList, l_endPathFindingNodeList],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_pathFinder), sf('JcGeographicPathFinderBase', 'NULL_GEOGRAPHIC_PATH_FINDER_BASE')),
        set(fld(this, f_pathFindingNodeCostInfoFactoryInterface), l_pathFindingNodeCostInfoFactoryInterface),
        set(fld(this, f_startPathFindingNodeList), l_startPathFindingNodeList),
        set(fld(this, f_endPathFindingNodeList), l_endPathFindingNodeList)]).

    
jmethod('JcPathFindingInfo', i, jm_getStartPathFindingNodeList, [],
    [nop,
        ret(fld(this, f_startPathFindingNodeList))]).

    
jmethod('JcPathFindingInfo', i, jm_getEndPathFindingNodeList, [],
    [nop,
        ret(fld(this, f_endPathFindingNodeList))]).

    
jmethod('JcPathFindingInfo', i, jm_getPathFinder, [],
    [nop,
        ret(fld(this, f_pathFinder))]).

    
jmethod('JcPathFindingInfo', i, jm_addStartPathFindingNode, [l_startPathFindingNode],
    [nop,
        do(send(fld(this, f_startPathFindingNodeList), jm_add, [l_startPathFindingNode]))]).

    
jmethod('JcPathFindingInfo', i, jm_addEndPathFindingNode, [l_endPathFindingNode],
    [nop,
        do(send(fld(this, f_endPathFindingNodeList), jm_add, [l_endPathFindingNode]))]).

    
jmethod('JcPathFindingInfo', i, jm_setPathFinder, [l_pathFinder],
    [nop,
        set(fld(this, f_pathFinder), l_pathFinder)]).

    
jmethod('JcPathFindingInfo', i, jm_getPathFindingNodeCostInfoFactoryInterface, [],
    [nop,
        ret(fld(this, f_pathFindingNodeCostInfoFactoryInterface))]).

