% Generated Code Do Not Modify

jclass('JcWaypointCellPositionHistory', 'JObject', [], [f_positionList = null, f_layerList = null], ['SINGLETON' = null], 'org.allbinary.game.layer.waypoint', class).

jmethod('JcWaypointCellPositionHistory', s, jclinit, [],
    [nop,
        set(sf('JcWaypointCellPositionHistory', 'SINGLETON'), new('JcWaypointCellPositionHistory', []))]).

jmethod('JcWaypointCellPositionHistory', s, jnew, [],
    [ret(alloc('JcWaypointCellPositionHistory', jinit_JcWaypointCellPositionHistory, [], false))]).

jmethod('JcWaypointCellPositionHistory', i, jinit_JcWaypointCellPositionHistory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_positionList), new('JcBasicArrayListD', [])),
        set(fld(this, f_layerList), new('JcBasicArrayListD', []))]).

    
jmethod('JcWaypointCellPositionHistory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcWaypointCellPositionHistory', 'SINGLETON'))]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_add, [l_cellPosition, l_layerInterface],
    [nop,
        do(send(fld(this, f_positionList), jm_add, [l_cellPosition])),
        do(send(fld(this, f_layerList), jm_add, [l_layerInterface]))]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_addList, [l_list, l_layerInterface],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(this, jm_add, [send(l_list, jm_get, [l_index]), l_layerInterface]))])]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_remove, [l_cellPosition],
    [nop,
        local(l_index, send(fld(this, f_positionList), jm_indexOf, [l_cellPosition])),
        if(cmp(ge, l_index, 0), [
            do(send(fld(this, f_positionList), jm_removeAt, [l_index])),
            do(send(fld(this, f_layerList), jm_removeAt, [l_index]))], [])]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_removeLayer, [l_layerInterface],
    [nop,
        local(l_index, 0),
        while(ne(l_index, neg(i, 1)), [
            set(l_index, send(fld(this, f_layerList), jm_indexOf, [l_layerInterface])),
            if(cmp(ge, l_index, 0), [
                do(send(fld(this, f_positionList), jm_removeAt, [l_index])),
                do(send(fld(this, f_layerList), jm_removeAt, [l_index]))], [])])]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_positionList), jm_clear, [])),
        do(send(fld(this, f_layerList), jm_clear, []))]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_isCellPositionWithDrop, [l_cellPosition],
    [nop,
        ret(send(fld(this, f_positionList), jm_contains, [l_cellPosition]))]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_anyCellPositionWithDrop, [l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(send(this, jm_isCellPositionWithDrop, [send(l_list, jm_get, [l_index])]), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcWaypointCellPositionHistory', i, jm_getLayerInterface, [l_cellPosition],
    [nop,
        local(l_index, send(fld(this, f_positionList), jm_indexOf, [l_cellPosition])),
        if(cmp(ge, l_index, 0), [
            ret(send(fld(this, f_layerList), jm_get, [l_index]))], [
            ret(sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'))])]).

