% Generated Code Do Not Modify

jclass('JcBasicGeographicMapUtil', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.media.graphics.geography.map', class).

jmethod('JcBasicGeographicMapUtil', s, jclinit, [],
    [nop,
        set(sf('JcBasicGeographicMapUtil', 'instance'), new('JcBasicGeographicMapUtil', []))]).

jmethod('JcBasicGeographicMapUtil', s, jnew, [],
    [ret(alloc('JcBasicGeographicMapUtil', jinit_JcBasicGeographicMapUtil, [], false))]).

jmethod('JcBasicGeographicMapUtil', i, jinit_JcBasicGeographicMapUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcBasicGeographicMapUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicGeographicMapUtil', 'instance'))]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_getBorderingRow, [l_direction, l_oldGeographicMapCellPosition],
    [nop,
        local(l_LOCATION_CHANGE, 1),
        switch(l_direction, [
        g([0], false, [
                ret(send(l_oldGeographicMapCellPosition, jm_getRow, []))]),
        g([1], false, [
                ret(send(l_oldGeographicMapCellPosition, jm_getRow, []))]),
        g([2], false, [
                ret(bin(i, add, send(l_oldGeographicMapCellPosition, jm_getRow, []), l_LOCATION_CHANGE))]),
        g([3], false, [
                ret(bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getRow, []), l_LOCATION_CHANGE))]),
        g([], true, [
                throw(new('JcException', ["Only Four Directions"]))])])]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_getBorderingColumn, [l_direction, l_oldGeographicMapCellPosition],
    [nop,
        local(l_LOCATION_CHANGE, 1),
        switch(l_direction, [
        g([0], false, [
                ret(bin(i, sub, send(l_oldGeographicMapCellPosition, jm_getColumn, []), l_LOCATION_CHANGE))]),
        g([1], false, [
                ret(bin(i, add, send(l_oldGeographicMapCellPosition, jm_getColumn, []), l_LOCATION_CHANGE))]),
        g([2], false, [
                ret(send(l_oldGeographicMapCellPosition, jm_getColumn, []))]),
        g([3], false, [
                ret(send(l_oldGeographicMapCellPosition, jm_getColumn, []))]),
        g([], true, [
                throw(new('JcException', ["Only Four Directions"]))])])]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_isSameCellPosition, [l_fromGeographicMapCellPosition, l_toGeographicMapCellPosition],
    [nop,
        local(l_fromColumn, send(l_fromGeographicMapCellPosition, jm_getColumn, [])),
        local(l_fromRow, send(l_fromGeographicMapCellPosition, jm_getRow, [])),
        local(l_goColumn, send(l_toGeographicMapCellPosition, jm_getColumn, [])),
        local(l_goRow, send(l_toGeographicMapCellPosition, jm_getRow, [])),
        if(and(eq(l_fromColumn, l_goColumn), eq(l_fromRow, l_goRow)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_createAllBinaryTiledLayerArray, [l_geographicMapInterfaceArray],
    [nop,
        local(l_tiledLayerArray, newarr([alen(l_geographicMapInterfaceArray)], null)),
        ret(send(this, jm_getAllBinaryTiledLayerArray, [l_geographicMapInterfaceArray, l_tiledLayerArray, 0]))]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_getAllBinaryTiledLayerArray, [l_geographicMapInterfaceArray, l_tiledLayerArray, l_startIndex],
    [nop,
        local(l_geographicMapInterface, null),
        local(l_size, alen(l_geographicMapInterfaceArray)),
        local(l_count, 0),
        for([local(l_index, bin(i, add, l_size, l_startIndex))], cmp(ge, pre(l_index, i, -1), l_startIndex), [], [
            set(l_geographicMapInterface, idx(l_geographicMapInterfaceArray, l_index)),
            set(idx(l_tiledLayerArray, post(l_count, i, 1)), send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []))]),
        ret(l_tiledLayerArray)]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_move, [l_geographicMapInterfaceArray, l_dx, l_dy],
    [nop,
        local(l_geographicMapInterface, null),
        local(l_size, alen(l_geographicMapInterfaceArray)),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_geographicMapInterface, idx(l_geographicMapInterfaceArray, l_index)),
            do(send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_moveDXY, [l_dx, l_dy]))])]).

    
jmethod('JcBasicGeographicMapUtil', i, jm_setPosition, [l_geographicMapInterfaceArray, l_x, l_y],
    [nop,
        local(l_geographicMapInterface, null),
        local(l_size, alen(l_geographicMapInterfaceArray)),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_geographicMapInterface, idx(l_geographicMapInterfaceArray, l_index)),
            do(send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_setPosition, [l_x, l_y, send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getZP, [])]))])]).

