% Generated Code Do Not Modify

jclass('JcPathGenerator', 'JObject', ['JcPathGeneratorInterface'], [], ['SINGLETON' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathGenerator', s, jclinit, [],
    [nop,
        set(sf('JcPathGenerator', 'SINGLETON'), new('JcPathGenerator', []))]).

    
jmethod('JcPathGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcPathGenerator', 'SINGLETON'))]).

    
jmethod('JcPathGenerator', s, jnew, [],
    [ret(alloc('JcPathGenerator', jinit_JcPathGenerator, [], false))]).

jmethod('JcPathGenerator', i, jinit_JcPathGenerator, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPathGenerator', i, jm_init, [l_geographicMapInterface, l_totalPaths],
    [nop]).

    
jmethod('JcPathGenerator', i, jm_getInstanceNoCache, [l_geographicMapInterface, l_pathFindingInfo, l_totalPaths],
    [nop,
        local(l_geographicMapCellPositionBasicArrayList, send(this, jm_create, [l_geographicMapInterface, l_pathFindingInfo, l_totalPaths])),
        ret(l_geographicMapCellPositionBasicArrayList)]).

    
jmethod('JcPathGenerator', i, jm_createList, [l_geographicMapInterface, l_geographicMapCellHistory, l_pathFindingInfo, l_totalPaths],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathGenerator', i, jm_create, [l_geographicMapInterface, l_pathFindingInfo, l_totalPaths],
    [nop,
        local(l_startPathFindingNodeList, send(l_pathFindingInfo, jm_getStartPathFindingNodeList, [])),
        local(l_endPathFindingNodeList, send(l_pathFindingInfo, jm_getEndPathFindingNodeList, [])),
        local(l_geographicPathFinderInterface, send(l_pathFindingInfo, jm_getPathFinder, [])),
        local(l_geographicMapCellPositionBasicArrayList, send(l_geographicPathFinderInterface, jm_searchTotalPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths])),
        ret(l_geographicMapCellPositionBasicArrayList)]).

    
jmethod('JcPathGenerator', i, jm_createN, [l_geographicMapInterface, l_pathFindingInfo, l_totalPaths, l_multipassState],
    [nop,
        local(l_startPathFindingNodeList, send(l_pathFindingInfo, jm_getStartPathFindingNodeList, [])),
        local(l_endPathFindingNodeList, send(l_pathFindingInfo, jm_getEndPathFindingNodeList, [])),
        local(l_geographicPathFinderInterface, send(l_pathFindingInfo, jm_getPathFinder, [])),
        local(l_geographicMapCellPositionBasicArrayList, send(l_geographicPathFinderInterface, jm_searchTotalPathN, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState])),
        ret(l_geographicMapCellPositionBasicArrayList)]).

    
jmethod('JcPathGenerator', i, jm_isValid, [l_pathList, l_geographicMapCellHistory],
    [nop,
        throw(new('JcRuntimeException', []))]).

