% Generated Code Do Not Modify

jclass('JcMiniMapLayer', 'JcAllBinaryLayer', ['JcGeographicMapCellPositionEventListenerInterface'], [f_allBinaryTiledLayer = null, f_geographicMapCellPositionFactory = null, f_list = null, f_basicColorList = null, f_positionList = null, f_animationInterface = null], [], 'org.allbinary.game.layer.geographic.map', class).

jmethod('JcMiniMapLayer', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryLayer', jclinit, []))]).

    
jmethod('JcMiniMapLayer', s, jnew, [l_geographicMapInterface, l_viewPosition],
    [ret(alloc('JcMiniMapLayer', jinit_JcMiniMapLayer, [l_geographicMapInterface, l_viewPosition], false))]).

jmethod('JcMiniMapLayer', i, jinit_JcMiniMapLayer, [l_geographicMapInterface, l_viewPosition],
    [nop,
        do(nv(this, 'JcAllBinaryLayer', jinit_JcAllBinaryLayer, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), new('JcRectangle', [send(scall('JcPointFactory', jm_getInstance, []), jm_createXY, [0, send(l_viewPosition, jm_getY, [])]), send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getWidth, []), send(send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, []), jm_getHeight, [])]), l_viewPosition])),
        set(fld(this, f_allBinaryTiledLayer), send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        set(fld(this, f_geographicMapCellPositionFactory), send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
        set(fld(this, f_animationInterface), new('JcCircleFilledAnimation', [send(fld(this, f_allBinaryTiledLayer), jm_getCellWidth, []), send(fld(this, f_allBinaryTiledLayer), jm_getCellHeight, []), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_basicColorList), new('JcBasicArrayListD', [])),
        set(fld(this, f_positionList), new('JcBasicArrayListD', [])),
        do(send(scall('JcGeographicMapCellPositionEventHandler', jm_getInstance, []), jm_addListener, [this])),
        do(send(this, jm_init, []))]).

    
jmethod('JcMiniMapLayer', i, jm_init, [],
    [nop,
        do(send(fld(this, f_allBinaryTiledLayer), jm_setPosition, [fld(this, f_x), fld(this, f_y), fld(this, f_z)]))]).

    
jmethod('JcMiniMapLayer', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcMiniMapLayer', i, jm_onRemoveGeographicMapCellPositionEvent, [l_geographicMapCellPositionEvent],
    [nop,
        local(l_colorCompositeInterface, send(l_geographicMapCellPositionEvent, jm_getSource, [])),
        local(l_index, send(fld(this, f_list), jm_indexOf, [l_colorCompositeInterface])),
        if(cmp(ge, l_index, 0), [
            do(send(fld(this, f_list), jm_removeAt, [l_index])),
            do(send(fld(this, f_basicColorList), jm_removeAt, [l_index])),
            do(send(fld(this, f_positionList), jm_removeAt, [l_index]))], [])]).

    
jmethod('JcMiniMapLayer', i, jm_onGeographicMapCellPositionEvent, [l_geographicMapCellPositionEvent],
    [nop,
        local(l_colorCompositeInterface, send(l_geographicMapCellPositionEvent, jm_getSource, [])),
        local(l_layerIndex, neg(i, 1)),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        local(l_nextColorCompositeInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_nextColorCompositeInterface, send(fld(this, f_list), jm_get, [l_index])),
            if(eq(l_nextColorCompositeInterface, l_colorCompositeInterface), [
                set(l_layerIndex, l_index),
                break], [])]),
        local(l_geographicMapCellPosition, send(fld(this, f_geographicMapCellPositionFactory), jm_getInstance, [send(l_geographicMapCellPositionEvent, jm_getGeographicMapCellPosition, [])])),
        local(l_point, send(l_geographicMapCellPosition, jm_getPoint, [])),
        if(eq(l_layerIndex, neg(i, 1)), [
            do(send(fld(this, f_list), jm_add, [l_colorCompositeInterface])),
            local(l_basicColor, send(l_colorCompositeInterface, jm_getBasicColorP, [])),
            do(send(fld(this, f_basicColorList), jm_add, [l_basicColor])),
            do(send(fld(this, f_positionList), jm_add, [l_point])),
            set(l_layerIndex, bin(i, sub, send(fld(this, f_basicColorList), jm_size, []), 1))], [
            do(send(fld(this, f_positionList), jm_set, [l_layerIndex, l_point]))])]).

    
jmethod('JcMiniMapLayer', i, jm_paintDots, [l_graphics],
    [nop,
        local(l_localPositionList, fld(this, f_positionList)),
        local(l_localBasicColorList, fld(this, f_basicColorList)),
        local(l_length, send(l_localPositionList, jm_size, [])),
        local(l_point, null),
        local(l_basicColor, null),
        for([local(l_index, l_length)], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_point, send(l_localPositionList, jm_get, [l_index])),
            set(l_basicColor, send(l_localBasicColorList, jm_get, [l_index])),
            do(send(l_graphics, jm_setColor, [send(l_basicColor, jm_intValue, [])])),
            do(send(fld(this, f_animationInterface), jm_setBasicColorP, [l_basicColor])),
            do(send(fld(this, f_animationInterface), jm_paintXY, [l_graphics, bin(i, add, send(l_point, jm_getX, []), fld(this, f_x)), bin(i, add, send(l_point, jm_getY, []), fld(this, f_y))]))])]).

    
jmethod('JcMiniMapLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryLayer', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_allBinaryTiledLayer), jm_paint, [l_graphics])),
        do(send(this, jm_paintDots, [l_graphics]))]).

