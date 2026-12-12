% Generated Code Do Not Modify

jclass('JcVisibleCellPositionsSingleton', 'JObject', ['JcBuildingEventListenerInterface', 'JcScrollMapEventListenerInterface'], [f_stationaryVisibleCellPositions = null, f_visibleCellPositions = null, f_currentlyVisibleCellPositions = null, f_ALL_VISIBLE_TILEDLAYER = null, f_simpleTiledLayer = null, f_paintSimpleTiledLayer = null, f_currentIndex = 0], ['instance' = null], 'org.allbinary.game.input.form', class).

jmethod('JcVisibleCellPositionsSingleton', s, jclinit, [],
    [nop,
        set(sf('JcVisibleCellPositionsSingleton', 'instance'), new('JcVisibleCellPositionsSingleton', []))]).

    
jmethod('JcVisibleCellPositionsSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVisibleCellPositionsSingleton', 'instance'))]).

    
jmethod('JcVisibleCellPositionsSingleton', s, jnew, [],
    [ret(alloc('JcVisibleCellPositionsSingleton', jinit_JcVisibleCellPositionsSingleton, [], false))]).

jmethod('JcVisibleCellPositionsSingleton', i, jinit_JcVisibleCellPositionsSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_stationaryVisibleCellPositions), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_SHORT_ARRAY_ARRAY)),
        set(fld(this, f_visibleCellPositions), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_SHORT_ARRAY_ARRAY)),
        set(fld(this, f_currentlyVisibleCellPositions), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_SHORT_ARRAY_ARRAY)),
        set(fld(this, f_ALL_VISIBLE_TILEDLAYER), new('JcSimpleTiledLayer', [0, 0, 0, 0])),
        set(fld(this, f_simpleTiledLayer), fld(this, f_ALL_VISIBLE_TILEDLAYER)),
        set(fld(this, f_paintSimpleTiledLayer), fld(this, f_ALL_VISIBLE_TILEDLAYER)),
        do(send(scall('JcLocalPlayerBuildingEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        do(send(scall('JcScrollMapEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_init, [l_simpleTiledLayer],
    [nop,
        set(fld(this, f_paintSimpleTiledLayer), fld(this, f_ALL_VISIBLE_TILEDLAYER)),
        set(fld(this, f_currentIndex), 0),
        local(l_rows, send(l_simpleTiledLayer, jm_getRows, [])),
        local(l_columns, send(l_simpleTiledLayer, jm_getColumns, [])),
        set(fld(this, f_stationaryVisibleCellPositions), newarr([l_rows, l_columns], 0)),
        set(fld(this, f_visibleCellPositions), newarr([l_rows, l_columns], 0)),
        set(fld(this, f_currentlyVisibleCellPositions), newarr([l_rows, l_columns], 0)),
        do(send(this, jm_setSimpleTiledLayer, [l_simpleTiledLayer]))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_onBuildingEvent, [l_event],
    [nop,
        set(fld(this, f_paintSimpleTiledLayer), fld(this, f_simpleTiledLayer))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_onMoveEvent, [l_scrollMapEvent],
    [nop,
        do(send(this, jm_move, [send(l_scrollMapEvent, jm_getDx, []), send(l_scrollMapEvent, jm_getDy, [])]))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_addStationaryCellPositions, [l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_cellPosition, send(l_list, jm_get, [l_index])),
            do(pre(idx(idx(fld(this, f_stationaryVisibleCellPositions), send(l_cellPosition, jm_getRow, [])), send(l_cellPosition, jm_getColumn, [])), i, 1))])]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_removeStationaryCellPositions, [l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_cellPosition, send(l_list, jm_get, [l_index])),
            do(pre(idx(idx(fld(this, f_stationaryVisibleCellPositions), send(l_cellPosition, jm_getRow, [])), send(l_cellPosition, jm_getColumn, [])), i, -1))])]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_update, [],
    [nop,
        if(eq(fld(this, f_currentIndex), 0), [
            local(l_temp, fld(this, f_currentlyVisibleCellPositions)),
            set(fld(this, f_currentlyVisibleCellPositions), fld(this, f_visibleCellPositions)),
            set(fld(this, f_visibleCellPositions), l_temp),
            for([local(l_index, bin(i, sub, alen(fld(this, f_visibleCellPositions)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                for([local(l_index2, bin(i, sub, alen(idx(fld(this, f_visibleCellPositions), 0)), 1))], cmp(ge, l_index2, 0), [do(pre(l_index2, i, -1))], [
                    set(idx(idx(fld(this, f_visibleCellPositions), l_index), l_index2), idx(idx(fld(this, f_stationaryVisibleCellPositions), l_index), l_index2))])])], []),
        do(pre(fld(this, f_currentIndex), i, 1)),
        if(cmp(gt, fld(this, f_currentIndex), 10), [
            set(fld(this, f_currentIndex), 0)], [])]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_shouldProcess, [],
    [nop,
        if(eq(fld(this, f_currentIndex), 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_addCellPositions, [l_list],
    [nop,
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_cellPosition, send(l_list, jm_get, [l_index])),
            do(pre(idx(idx(fld(this, f_visibleCellPositions), send(l_cellPosition, jm_getRow, [])), send(l_cellPosition, jm_getColumn, [])), i, 1))])]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_isVisible, [l_cellPosition],
    [nop,
        if(cmp(gt, idx(idx(fld(this, f_visibleCellPositions), send(l_cellPosition, jm_getRow, [])), send(l_cellPosition, jm_getColumn, [])), 0), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_move, [l_dx, l_dy],
    [nop,
        do(send(send(this, jm_getSimpleTiledLayer, []), jm_moveDXY, [l_dx, l_dy]))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_paintSimpleTiledLayer), jm_paint, [l_graphics, fld(this, f_currentlyVisibleCellPositions)]))]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_setSimpleTiledLayer, [l_simpleTiledLayer],
    [nop,
        set(fld(this, f_simpleTiledLayer), l_simpleTiledLayer)]).

    
jmethod('JcVisibleCellPositionsSingleton', i, jm_getSimpleTiledLayer, [],
    [nop,
        ret(fld(this, f_simpleTiledLayer))]).

