% Generated Code Do Not Modify

jclass('JcGeographicPathFinderBase', 'JObject', [], [f_commonStrings = null], ['NULL_GEOGRAPHIC_PATH_FINDER_BASE' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcGeographicPathFinderBase', s, jclinit, [],
    [nop,
        set(sf('JcGeographicPathFinderBase', 'NULL_GEOGRAPHIC_PATH_FINDER_BASE'), new('JcGeographicPathFinderBase', []))]).

jmethod('JcGeographicPathFinderBase', s, jnew, [],
    [ret(alloc('JcGeographicPathFinderBase', jinit_JcGeographicPathFinderBase, [], false))]).

jmethod('JcGeographicPathFinderBase', i, jinit_JcGeographicPathFinderBase, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcGeographicPathFinderBase', i, jm_searchTotalPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcGeographicPathFinderBase', i, jm_searchTotalPathN, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_totalPaths, l_multipassState],
    [nop,
        throw(new('JcRuntimeException', []))]).

