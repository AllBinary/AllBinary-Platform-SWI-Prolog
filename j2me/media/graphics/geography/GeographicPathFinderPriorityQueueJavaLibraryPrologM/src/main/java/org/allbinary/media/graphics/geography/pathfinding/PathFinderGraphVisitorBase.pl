% Generated Code Do Not Modify

jclass('JcPathFinderGraphVisitorBase', 'JObject', [], [], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFinderGraphVisitorBase', s, jclinit, [],
    [nop]).

jmethod('JcPathFinderGraphVisitorBase', s, jnew, [],
    [ret(alloc('JcPathFinderGraphVisitorBase', jinit_JcPathFinderGraphVisitorBase, [], false))]).

jmethod('JcPathFinderGraphVisitorBase', i, jinit_JcPathFinderGraphVisitorBase, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcPathFinderGraphVisitorBase', i, jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathFinderGraphVisitorBase', i, jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathFinderGraphVisitorBase', i, jm_isValid, [l_graphPath],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcPathFinderGraphVisitorBase', i, jm_getInvalidReason, [l_graphPath],
    [nop,
        throw(new('JcRuntimeException', []))]).

