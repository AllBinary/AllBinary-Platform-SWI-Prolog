% Generated Code Do Not Modify

jclass('JcBasePathFinderGraphVisitor', 'JcPathFinderGraphVisitorBase', [], [f_geographicMapInterface = null, f_edgeMinimum = 0, f_minPathWeight = 0, f_maxPathWeight = 0], [], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcBasePathFinderGraphVisitor', s, jclinit, [],
    [nop,
        do(scall('JcPathFinderGraphVisitorBase', jclinit, []))]).

    
jmethod('JcBasePathFinderGraphVisitor', s, jnew, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [ret(alloc('JcBasePathFinderGraphVisitor', jinit_JcBasePathFinderGraphVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight], false))]).

jmethod('JcBasePathFinderGraphVisitor', i, jinit_JcBasePathFinderGraphVisitor, [l_geographicMapInterface, l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [nop,
        do(nv(this, 'JcPathFinderGraphVisitorBase', jinit_JcPathFinderGraphVisitorBase, [])),
        set(fld(this, f_geographicMapInterface), l_geographicMapInterface),
        set(fld(this, f_edgeMinimum), l_edgeMinimum),
        set(fld(this, f_minPathWeight), l_minPathWeight),
        set(fld(this, f_maxPathWeight), l_maxPathWeight)]).

    
jmethod('JcBasePathFinderGraphVisitor', i, jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcPathFinderGraphVisitorBase', jm_visit, [l_graph, l_startPathFindingNodeList, l_endPathFindingNodeList]))], [])]).

    
jmethod('JcBasePathFinderGraphVisitor', i, jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList],
    [nop,
        if(any([and(ne(l_startPathFindingNodeList, null), not(inst(l_startPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_endPathFindingNodeList, null), not(inst(l_endPathFindingNodeList, 'JcBasicArrayList'))), and(ne(l_pathList, null), not(inst(l_pathList, 'JcBasicArrayList')))]), [ret(sup(this, 'JcPathFinderGraphVisitorBase', jm_fixPath, [l_startPathFindingNodeList, l_endPathFindingNodeList, l_pathList]))], []),
        for([local(l_index, bin(i, sub, send(l_startPathFindingNodeList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_startPathFindingNode, send(l_startPathFindingNodeList, jm_get, [l_index])),
            do(send(l_pathList, jm_remove, [fld(l_startPathFindingNode, f_geographicMapCellPosition)])),
            do(send(l_pathList, jm_addAt, [0, fld(l_startPathFindingNode, f_geographicMapCellPosition)]))])]).

    
jmethod('JcBasePathFinderGraphVisitor', i, jm_isValid, [l_graphPath],
    [nop,
        if(any([and(ne(l_graphPath, null), not(inst(l_graphPath, 'JcGraphPath')))]), [ret(sup(this, 'JcPathFinderGraphVisitorBase', jm_isValid, [l_graphPath]))], []),
        if(and(and(cmp(gt, send(send(l_graphPath, jm_getEdgeList, []), jm_size, []), fld(this, f_edgeMinimum)), cmp(lt, send(l_graphPath, jm_getWeight, []), conv(l, fld(this, f_maxPathWeight)))), cmp(gt, send(l_graphPath, jm_getWeight, []), conv(l, fld(this, f_minPathWeight)))), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBasePathFinderGraphVisitor', i, jm_getInvalidReason, [l_graphPath],
    [nop,
        if(any([and(ne(l_graphPath, null), not(inst(l_graphPath, 'JcGraphPath')))]), [ret(sup(this, 'JcPathFinderGraphVisitorBase', jm_getInvalidReason, [l_graphPath]))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        if(cmp(lt, send(send(l_graphPath, jm_getEdgeList, []), jm_size, []), fld(this, f_edgeMinimum)), [
            do(send(l_stringBuffer, jm_append, [cat(str("Ignoring Small: "), str(send(send(l_graphPath, jm_getEdgeList, []), jm_size, [])))]))], []),
        if(cmp(le, send(l_graphPath, jm_getWeight, []), conv(l, fld(this, f_minPathWeight))), [
            do(send(l_stringBuffer, jm_append, [cat(str(" Low Weighted Path: "), str(send(l_graphPath, jm_getWeight, [])))]))], []),
        if(cmp(ge, send(l_graphPath, jm_getWeight, []), conv(l, fld(this, f_maxPathWeight))), [
            do(send(l_stringBuffer, jm_append, [cat(str(" To High Weighted Path: "), str(send(l_graphPath, jm_getWeight, [])))]))], []),
        ret(send(l_stringBuffer, jm_toString, []))]).

