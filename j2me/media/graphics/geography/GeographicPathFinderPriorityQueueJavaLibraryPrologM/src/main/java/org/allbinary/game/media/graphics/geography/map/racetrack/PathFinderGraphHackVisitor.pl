% Generated Code Do Not Modify

jclass('JcPathFinderGraphHackVisitor', 'JcBasePathFinderGraphVisitor', [], [], [], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcPathFinderGraphHackVisitor', s, jclinit, [],
    [nop,
        do(scall('JcBasePathFinderGraphVisitor', jclinit, []))]).

    
jmethod('JcPathFinderGraphHackVisitor', s, jnew, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [ret(alloc('JcPathFinderGraphHackVisitor', jinit_JcPathFinderGraphHackVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight], false))]).

jmethod('JcPathFinderGraphHackVisitor', i, jinit_JcPathFinderGraphHackVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [nop,
        do(nv(this, 'JcBasePathFinderGraphVisitor', jinit_JcBasePathFinderGraphVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight]))]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcBasePathFinderGraphVisitor', jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList]))], []),
        do(send(this, jm_fixStart, [l_graph, l_startPathFindingNodeList])),
        do(send(this, jm_fixEnd, [l_graph, l_endPathFindingNodeList])),
        do(send(this, jm_fixOverPassEdges, [l_graph]))]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixStart, [l_graph, l_startPathFindingNodeList],
    [nop]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixEnd, [l_graph, l_endPathFindingNodeList],
    [nop]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixOverPassEdges, [l_graph],
    [nop]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_pathList, null), not(inst(l_pathList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcBasePathFinderGraphVisitor', jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList]))], [])]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_removeOverPassEdges, [l_pathList],
    [nop]).

    
jmethod('JcPathFinderGraphHackVisitor', i, jm_isValid, [l_graphPath],
    [nop,
        ret(false)]).

