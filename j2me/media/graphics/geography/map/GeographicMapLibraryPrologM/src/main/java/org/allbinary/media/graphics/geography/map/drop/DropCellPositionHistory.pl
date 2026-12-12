% Generated Code Do Not Modify

jclass('JcDropCellPositionHistory', 'JObject', [], [f_cellPositionFactory = null, f_positionList = null, f_layerList = null], ['SINGLETON' = null], 'org.allbinary.media.graphics.geography.map.drop', class).

jmethod('JcDropCellPositionHistory', s, jclinit, [],
    [nop,
        set(sf('JcDropCellPositionHistory', 'SINGLETON'), new('JcDropCellPositionHistory', []))]).

jmethod('JcDropCellPositionHistory', s, jnew, [],
    [ret(alloc('JcDropCellPositionHistory', jinit_JcDropCellPositionHistory, [], false))]).

jmethod('JcDropCellPositionHistory', i, jinit_JcDropCellPositionHistory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_cellPositionFactory), scall('JcCellPositionFactory', jm_getInstance, [])),
        set(fld(this, f_positionList), new('JcBasicArrayListD', [])),
        set(fld(this, f_layerList), new('JcBasicArrayListD', []))]).

    
jmethod('JcDropCellPositionHistory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDropCellPositionHistory', 'SINGLETON'))]).

    
jmethod('JcDropCellPositionHistory', i, jm_add, [l_cellPosition, l_layerInterface],
    [nop,
        do(send(fld(this, f_positionList), jm_add, [l_cellPosition])),
        do(send(fld(this, f_layerList), jm_add, [l_layerInterface]))]).

    
jmethod('JcDropCellPositionHistory', i, jm_addAll, [l_list, l_layerInterface],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(this, jm_add, [send(l_list, jm_get, [l_index]), l_layerInterface]))])]).

    
jmethod('JcDropCellPositionHistory', i, jm_remove, [l_cellPosition],
    [nop,
        local(l_index, send(fld(this, f_positionList), jm_indexOf, [l_cellPosition])),
        if(cmp(ge, l_index, 0), [
            do(send(fld(this, f_positionList), jm_removeAt, [l_index])),
            do(send(fld(this, f_layerList), jm_removeAt, [l_index]))], [])]).

    
jmethod('JcDropCellPositionHistory', i, jm_removeAll, [l_layerInterface],
    [nop,
        local(l_index, 0),
        while(ne(l_index, neg(i, 1)), [
            set(l_index, send(fld(this, f_layerList), jm_indexOf, [l_layerInterface])),
            if(cmp(ge, l_index, 0), [
                do(send(fld(this, f_positionList), jm_removeAt, [l_index])),
                do(send(fld(this, f_layerList), jm_removeAt, [l_index]))], [])])]).

    
jmethod('JcDropCellPositionHistory', i, jm_clear, [],
    [nop,
        do(send(fld(this, f_positionList), jm_clear, [])),
        do(send(fld(this, f_layerList), jm_clear, []))]).

    
jmethod('JcDropCellPositionHistory', i, jm_isCellPositionWithDrop, [l_cellPosition],
    [nop,
        ret(send(fld(this, f_positionList), jm_contains, [l_cellPosition]))]).

    
jmethod('JcDropCellPositionHistory', i, jm_anyCellPositionWithDrop, [l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            if(send(this, jm_isCellPositionWithDrop, [send(l_list, jm_get, [l_index])]), [
                ret(true)], [])]),
        ret(false)]).

    
jmethod('JcDropCellPositionHistory', i, jm_getCellPositionWithDrop, [l_list],
    [nop,
        local(l_cellPosition, null),
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_cellPosition, send(l_list, jm_get, [l_index])),
            if(send(this, jm_isCellPositionWithDrop, [l_cellPosition]), [
                ret(l_cellPosition)], [])]),
        ret(fld(fld(this, f_cellPositionFactory), f_NONE))]).

    
jmethod('JcDropCellPositionHistory', i, jm_getLayerInterface, [l_cellPosition],
    [nop,
        local(l_index, send(fld(this, f_positionList), jm_indexOf, [l_cellPosition])),
        if(cmp(ge, l_index, 0), [
            ret(send(fld(this, f_layerList), jm_get, [l_index]))], [
            ret(sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER'))])]).

