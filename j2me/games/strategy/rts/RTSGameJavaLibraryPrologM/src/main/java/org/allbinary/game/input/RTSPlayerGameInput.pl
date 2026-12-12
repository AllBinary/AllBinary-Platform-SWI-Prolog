% Generated Code Do Not Modify

jclass('JcRTSPlayerGameInput', 'JcPlayerGameInput', [], [f_inputProcessorArray = null, f_removeInputProcessorArray = null, f_inputList = null, f_isSingleKeyProcessing = false, f_gameCanvas = null, f_motionGestureInputList = null, f_scrollPlayerGameInput = null, f_selectedRTSLayerPlayerGameInput = null, f_towerInfoPaintable = null, f_rtsPlayerLayerInterface = null, f_layerPositionFinderInterface = null, f_selectedRtsFormInput = null], [], 'org.allbinary.game.input', class).

jmethod('JcRTSPlayerGameInput', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, []))]).

    
jmethod('JcRTSPlayerGameInput', s, jnew, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface],
    [ret(alloc('JcRTSPlayerGameInput', jinit_JcRTSPlayerGameInput, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface], false))]).

jmethod('JcRTSPlayerGameInput', i, jinit_JcRTSPlayerGameInput, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [l_inputList, new('JcBasicArrayListD', []), l_playerInputId])),
        set(fld(this, f_inputProcessorArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_removeInputProcessorArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_isSingleKeyProcessing), or(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)]), send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_PRESS)]))),
        set(fld(this, f_motionGestureInputList), new('JcBasicArrayListD', [])),
        set(fld(this, f_selectedRtsFormInput), scall('JcNullRTSFormInputFactory', jm_getInstance, [])),
        do(send(this, jm_initInputProcessors, [])),
        set(fld(this, f_gameCanvas), l_gameCanvas),
        set(fld(this, f_inputList), l_inputList),
        set(fld(this, f_towerInfoPaintable), l_towerInfoPaintable),
        set(fld(this, f_rtsPlayerLayerInterface), l_rtsPlayerLayerInterface),
        set(fld(this, f_selectedRTSLayerPlayerGameInput), new('JcSelectedRTSLayersPlayerGameInput', [send(this, jm_getRTSLayerInfoPaintable, []), send(this, jm_getRtsPlayerLayerInterface, []), fld(this, f_inputList), l_playerInputId, l_selectRTSLayerVisitorFactoryInterface])),
        if(ne(fld(this, f_rtsPlayerLayerInterface), sf('JcNullRTSLayer', 'NULL_RTS_LAYER')), [
            do(send(this, jm_setSelectedRtsFormInput, [send(fld(this, f_rtsPlayerLayerInterface), jm_getRTSFormInput, [])]))], []),
        local(l_geographicMapCompositeInterface, send(fld(this, f_gameCanvas), jm_getLayerManager, [])),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        set(fld(this, f_scrollPlayerGameInput), new('JcScrollMapPlayerGameInput', [l_geographicMapInterface, fld(this, f_inputList), l_playerInputId])),
        set(fld(this, f_layerPositionFinderInterface), l_layerPositionFinderInterface)]).

    
jmethod('JcRTSPlayerGameInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        do(send(fld(this, f_selectedRTSLayerPlayerGameInput), jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        if(ne(fld(this, f_selectedRtsFormInput), scall('JcNullRTSFormInputFactory', jm_getInstance, [])), [
            do(send(fld(this, f_selectedRtsFormInput), jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], [])]).

    
jmethod('JcRTSPlayerGameInput', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onDisplayChangeEvent"])),
            do(send(send(this, jm_getRTSLayerInfoPaintable, []), jm_update, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onDisplayChangeEvent", l_e]))])], none)]).

    
jmethod('JcRTSPlayerGameInput', i, jm_left, [],
    [nop,
        do(send(send(fld(this, f_rtsPlayerLayerInterface), jm_getCurrentScrollSelectionForm, []), jm_processInputKey, [sf('JcCanvas', 'LEFT')]))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_right, [],
    [nop,
        do(send(send(fld(this, f_rtsPlayerLayerInterface), jm_getCurrentScrollSelectionForm, []), jm_processInputKey, [sf('JcCanvas', 'RIGHT')]))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_initInputProcessors, [],
    [nop,
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'LEFT')), new('JcRTSPlayerLeftGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM0')), idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'LEFT'))),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'RIGHT')), new('JcRTSPlayerRightGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_POUND')), idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'RIGHT'))),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1')), new('JcRTSPlayerFireGameInputProcessor', [this])),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM3')), idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1'))),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM3')), idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1'))),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'LEFT')), idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1'))),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'RIGHT')), idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1'))),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM0')), idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1'))),
        set(idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_POUND')), idx(fld(this, f_removeInputProcessorArray), sf('JcCanvas', 'KEY_NUM1'))),
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_inputProcessorArray)])),
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_removeInputProcessorArray)]))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_processInput, [l_layerManager],
    [nop,
        try([
            do(send(this, jm_processMotionInput, [l_layerManager])),
            local(l_size, send(fld(this, f_inputList), jm_size, [])),
            local(l_key, 0),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_gameKeyEvent, send(fld(this, f_inputList), jm_get, [l_index])),
                set(l_key, send(l_gameKeyEvent, jm_getKey, [])),
                do(send(send(this, jm_getScrollPlayerGameInput, []), jm_processInputKey, [l_key])),
                do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_processInputKey, [l_key])),
                do(send(idx(fld(this, f_inputProcessorArray), l_key), jm_processEvent, [l_layerManager, l_gameKeyEvent])),
                do(send(idx(fld(this, f_removeInputProcessorArray), l_key), jm_processEvent, [l_layerManager, l_gameKeyEvent]))]),
            if(send(this, jm_isIsSingleKeyProcessing, []), [
                do(send(this, jm_clear, []))], [
                do(send(this, jm_update, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_PROCESS_INPUT), l_e]))])], none)]).

    
jmethod('JcRTSPlayerGameInput', i, jm_processMotionInput, [l_layerManager],
    [nop]).

    
jmethod('JcRTSPlayerGameInput', i, jm_select, [l_motionGestureEvent],
    [nop,
        local(l_point, send(l_motionGestureEvent, jm_getCurrentPoint, [])),
        local(l_geographicMapCompositeInterface, send(fld(this, f_gameCanvas), jm_getLayerManager, [])),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_x, bin(i, add, send(l_point, jm_getX, []), send(l_allBinaryTiledLayer, jm_getXP, []))),
        local(l_y, bin(i, add, send(l_point, jm_getY, []), send(l_allBinaryTiledLayer, jm_getYP, []))),
        local(l_geographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXYNoThrow, [l_x, l_y])),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
            local(l_layer, send(fld(this, f_layerPositionFinderInterface), jm_getLayerInterface, [l_geographicMapCellPosition])),
            if(eq(l_layer, sf('JcAllBinaryLayer', 'NULL_ALLBINARY_LAYER')), [
                set(l_layer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))], [
                set(l_geographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXY, [send(l_layer, jm_getXP, []), send(l_layer, jm_getYP, [])]))]),
            local(l_foundRTSLayer, l_layer),
            do(send(this, jm_setSelectedRTSLayer, [l_foundRTSLayer, l_geographicMapCellPosition]))], [
            local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, ["Off Of Map -"]), jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)]), jm_appendint, [send(l_allBinaryTiledLayer, jm_getWidth, [])]), jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)]), jm_appendint, [send(l_allBinaryTiledLayer, jm_getHeight, [])]), jm_toString, []), this, "select"]))])]).

    
jmethod('JcRTSPlayerGameInput', i, jm_setSelectedRTSLayer, [l_rtsLayer, l_geographicMapCellPosition],
    [nop,
        do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_setSelectedRTSLayer, [l_rtsLayer]))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_paint, [l_graphics],
    [nop,
        local(l_geographicMapCellPosition, send(send(this, jm_getSelectedRtsFormInput, []), jm_getSelectedGeographicCellPosition, [])),
        local(l_geographicMapCompositeInterface, send(fld(this, f_gameCanvas), jm_getLayerManager, [])),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        do(send(l_graphics, jm_setColor, [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_GREEN), jm_intValue, [])])),
        local(l_list, send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_getPaintSelectedRTSLayersList, [])),
        local(l_width, 0),
        local(l_height, 0),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                local(l_rtsLayer, send(l_list, jm_get, [l_index])),
                set(l_width, send(l_rtsLayer, jm_getWidth, [])),
                set(l_height, send(l_rtsLayer, jm_getHeight, [])),
                do(send(l_graphics, jm_drawRect, [bin(i, sub, send(l_rtsLayer, jm_getXP, []), send(l_allBinaryTiledLayer, jm_getXP, [])), bin(i, sub, send(l_rtsLayer, jm_getYP, []), send(l_allBinaryTiledLayer, jm_getYP, [])), l_width, l_height]))])], [
            if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            local(l_point, send(l_geographicMapCellPosition, jm_getPoint, [])),
            set(l_width, send(l_allBinaryTiledLayer, jm_getCellWidth, [])),
            set(l_height, send(l_allBinaryTiledLayer, jm_getCellHeight, [])),
            do(send(l_graphics, jm_drawRect, [bin(i, sub, send(l_point, jm_getX, []), send(l_allBinaryTiledLayer, jm_getXP, [])), bin(i, sub, send(l_point, jm_getY, []), send(l_allBinaryTiledLayer, jm_getYP, [])), l_width, l_height]))], [])])]).

    
jmethod('JcRTSPlayerGameInput', i, jm_updatePaintable, [],
    [nop]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getSelectedBuildingPlayerGameInput, [],
    [nop,
        ret(fld(this, f_selectedRTSLayerPlayerGameInput))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getSelectedRtsFormInput, [],
    [nop,
        ret(fld(this, f_selectedRtsFormInput))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_setSelectedRtsFormInput, [l_selectedRtsFormInput],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["RTSFormInput: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_selectedRtsFormInput])]), jm_toString, []), this, "setSelectedRtsFormInput"])),
        set(fld(this, f_selectedRtsFormInput), l_selectedRtsFormInput)]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getRtsPlayerLayerInterface, [],
    [nop,
        ret(fld(this, f_rtsPlayerLayerInterface))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getRTSLayerInfoPaintable, [],
    [nop,
        ret(fld(this, f_towerInfoPaintable))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getMotionGestureInputList, [],
    [nop,
        ret(fld(this, f_motionGestureInputList))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getGameCanvas, [],
    [nop,
        ret(fld(this, f_gameCanvas))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_isIsSingleKeyProcessing, [],
    [nop,
        ret(fld(this, f_isSingleKeyProcessing))]).

    
jmethod('JcRTSPlayerGameInput', i, jm_getScrollPlayerGameInput, [],
    [nop,
        ret(fld(this, f_scrollPlayerGameInput))]).

