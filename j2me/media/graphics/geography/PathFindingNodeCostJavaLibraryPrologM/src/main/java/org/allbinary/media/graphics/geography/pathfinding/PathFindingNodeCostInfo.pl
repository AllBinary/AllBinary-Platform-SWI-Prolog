% Generated Code Do Not Modify

jclass('JcPathFindingNodeCostInfo', 'JObject', ['JcComparable'], [f_pathFindingNodeCostInfoData = null, f_costFromStartP = 0, f_costToEndP = 0, f_totalCostP = 0], [], 'org.allbinary.media.graphics.geography.pathfinding', class).

jmethod('JcPathFindingNodeCostInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcPathFindingNodeCostInfo', s, jnew, [l_costFromStart, l_costToGoal],
    [ret(alloc('JcPathFindingNodeCostInfo', jinit_JcPathFindingNodeCostInfo, [l_costFromStart, l_costToGoal], false))]).

jmethod('JcPathFindingNodeCostInfo', i, jinit_JcPathFindingNodeCostInfo, [l_costFromStart, l_costToGoal],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_pathFindingNodeCostInfoData), scall('JcPathFindingNodeCostInfoData', jm_getInstance, [])),
        set(fld(this, f_costFromStartP), l_costFromStart),
        set(fld(this, f_costToEndP), l_costToGoal),
        do(send(this, jm_setCalculatedTotalCost, []))]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_setCostToEnd, [l_costToEnd],
    [nop,
        set(fld(this, f_costToEndP), l_costToEnd)]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_setTotalCost, [l_totalCost],
    [nop,
        set(fld(this, f_totalCostP), l_totalCost)]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_setCalculatedTotalCost, [],
    [nop,
        set(fld(this, f_totalCostP), bin(l, add, fld(this, f_costFromStartP), fld(this, f_costToEndP))),
        if(cmp(gt, fld(this, f_totalCostP), conv(l, fld(fld(this, f_pathFindingNodeCostInfoData), f_MAX_NODE_COST))), [
            throw(new('JcException', ["Max Cost Exceeded"]))], [])]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_setCostFromStart, [l_cost],
    [nop,
        set(fld(this, f_costFromStartP), l_cost)]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_addCostFromStart, [l_cost],
    [nop,
        set(fld(this, f_costFromStartP), bin(l, add, fld(this, f_costFromStartP), l_cost))]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_compareTo, [l_pathFindingNodeCostInfo],
    [nop,
        if(cmp(lt, fld(this, f_totalCostP), fld(l_pathFindingNodeCostInfo, f_totalCostP)), [
            ret(neg(i, 1))], [
            if(cmp(gt, fld(this, f_totalCostP), fld(l_pathFindingNodeCostInfo, f_totalCostP)), [
            ret(1)], [])]),
        ret(0)]).

    
jmethod('JcPathFindingNodeCostInfo', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [send(send(this, jm_getClass, []), jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_COLON_SEP)])),
        do(send(l_stringBuffer, jm_append, ["CostFromStart: "])),
        do(send(l_stringBuffer, jm_appendlong, [fld(this, f_costFromStartP)])),
        do(send(l_stringBuffer, jm_append, [" CostToEnd: "])),
        do(send(l_stringBuffer, jm_appendlong, [fld(this, f_costToEndP)])),
        do(send(l_stringBuffer, jm_append, [" TotalCost: "])),
        do(send(l_stringBuffer, jm_appendlong, [fld(this, f_totalCostP)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

