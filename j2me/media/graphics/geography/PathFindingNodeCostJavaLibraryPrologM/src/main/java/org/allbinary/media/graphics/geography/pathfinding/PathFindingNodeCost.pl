% Generated Code Do Not Modify

jclass('JcPathFindingNodeCost', 'JcPathFindingNode', ['JcComparable'], [f_commonSeps = null, f_pathFindingNodeCostInfoP = null], ['NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY' = null], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNodeCost', s, jclinit, [],
    [nop,
        do(scall('JcPathFindingNode', jclinit, [])),
        set(sf('JcPathFindingNodeCost', 'NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY'), newarr([0, 0], null))]).

    
jmethod('JcPathFindingNodeCost', s, jnew, [l_parent, l_geographicMapCellPosition, l_pathFindingNodeCostInfo],
    [ret(alloc('JcPathFindingNodeCost', jinit_JcPathFindingNodeCost, [l_parent, l_geographicMapCellPosition, l_pathFindingNodeCostInfo], false))]).

jmethod('JcPathFindingNodeCost', i, jinit_JcPathFindingNodeCost, [l_parent, l_geographicMapCellPosition, l_pathFindingNodeCostInfo],
    [nop,
        do(nv(this, 'JcPathFindingNode', jinit_JcPathFindingNode, [l_parent, l_geographicMapCellPosition])),
        set(fld(this, f_commonSeps), scall('JcCommonSeps', jm_getInstance, [])),
        set(fld(this, f_pathFindingNodeCostInfoP), l_pathFindingNodeCostInfo),
        if(eq(fld(this, f_geographicMapCellPosition), null), [
            throw(new('JcException', ["No GeographicMapCellPosition"]))], []),
        if(eq(send(this, jm_getPathFindingNodeCostInfo, []), null), [
            throw(new('JcException', ["No PathFindingNodeCostInfo"]))], [])]).

    
jmethod('JcPathFindingNodeCost', i, jm_getPathFindingNodeCostInfo, [],
    [nop,
        ret(fld(this, f_pathFindingNodeCostInfoP))]).

    
jmethod('JcPathFindingNodeCost', i, jm_setPathFindingNodeCostInfo, [l_pathFindingNodeCostInfo],
    [nop,
        set(fld(this, f_pathFindingNodeCostInfoP), l_pathFindingNodeCostInfo)]).

    
jmethod('JcPathFindingNodeCost', i, jm_compareTo, [l_pathFindingNodeCost],
    [nop,
        ret(send(fld(this, f_pathFindingNodeCostInfoP), jm_compareTo, [fld(l_pathFindingNodeCost, f_pathFindingNodeCostInfoP)]))]).

    
jmethod('JcPathFindingNodeCost', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getPathFindingNodeCostInfo, []), jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [" Path: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_geographicMapCellPosition), jm_toString, [])])),
        local(l_pathFindingNode, fld(this, f_parent)),
        while(ne(l_pathFindingNode, null), [
            do(send(l_stringBuffer, jm_append, [send(fld(l_pathFindingNode, f_geographicMapCellPosition), jm_toString, [])])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonSeps), f_SPACE)])),
            set(l_pathFindingNode, fld(l_pathFindingNode, f_parent))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

