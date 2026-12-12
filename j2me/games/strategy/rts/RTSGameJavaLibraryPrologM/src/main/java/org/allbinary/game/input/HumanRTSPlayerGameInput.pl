% Generated Code Do Not Modify

jclass('JcHumanRTSPlayerGameInput', 'JcRTSPlayerGameInput', ['JcBaseMotionGestureEventListener'], [f_isDragging = false, f_gameStateFactory = null, f_rectangleCollisionUtil = null, f_touchMotionGestureFactory = null, f_PRESSED = null, f_RELEASED = null, f_touchButtonsBuilderFactory = null, f_notYoursGameNotificationEvent = null, f_selectedRtsLayer = null, f_startPoint = null, f_endPoint = null, f_POSSIBLE = null, f_AT = null, f_METHOD = null, f_ADDING = null, f_SPACE = null, f_multiSelectPaintable = null], [], 'org.allbinary.game.input', class).

jmethod('JcHumanRTSPlayerGameInput', s, jclinit, [],
    [nop,
        do(scall('JcRTSPlayerGameInput', jclinit, []))]).

    
jmethod('JcHumanRTSPlayerGameInput', s, jnew, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface, l_touchButtonsBuilderFactory],
    [ret(alloc('JcHumanRTSPlayerGameInput', jinit_JcHumanRTSPlayerGameInput, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface, l_touchButtonsBuilderFactory], false))]).

jmethod('JcHumanRTSPlayerGameInput', i, jinit_JcHumanRTSPlayerGameInput, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface, l_touchButtonsBuilderFactory],
    [nop,
        do(nv(this, 'JcRTSPlayerGameInput', jinit_JcRTSPlayerGameInput, [l_gameCanvas, l_inputList, l_playerInputId, l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_layerPositionFinderInterface, l_selectRTSLayerVisitorFactoryInterface])),
        set(fld(this, f_isDragging), false),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, [])),
        set(fld(this, f_rectangleCollisionUtil), scall('JcRectangleCollisionUtil', jm_getInstance, [])),
        set(fld(this, f_touchMotionGestureFactory), scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
        set(fld(this, f_PRESSED), fld(fld(this, f_touchMotionGestureFactory), f_PRESSED)),
        set(fld(this, f_RELEASED), fld(fld(this, f_touchMotionGestureFactory), f_RELEASED)),
        set(fld(this, f_selectedRtsLayer), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])),
        set(fld(this, f_startPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_endPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_POSSIBLE), "Possible: "),
        set(fld(this, f_AT), "At: "),
        set(fld(this, f_METHOD), "makeSelection"),
        set(fld(this, f_ADDING), "Adding: "),
        set(fld(this, f_SPACE), fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)),
        set(fld(this, f_multiSelectPaintable), new('JcMultiSelectPaintable', [])),
        set(fld(this, f_touchButtonsBuilderFactory), l_touchButtonsBuilderFactory),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_notYoursGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NOT_YOURS), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcRTSPlayerGameInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_notYoursGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_processDraggingMotionInput, [l_layerManager],
    [nop,
        local(l_motionGestureEvent, send(send(this, jm_getMotionGestureInputList, []), jm_get, [bin(i, sub, send(send(this, jm_getMotionGestureInputList, []), jm_size, []), 1)])),
        local(l_motionGestureInput, send(l_motionGestureEvent, jm_getMotionGesture, [])),
        local(l_rtsFormInput, send(this, jm_getSelectedRtsFormInput, [])),
        if(eq(l_motionGestureInput, fld(this, f_PRESSED)), [
            local(l_point, send(l_motionGestureEvent, jm_getCurrentPoint, [])),
            if(send(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getCurrentScrollSelectionForm, []), jm_isInForm, [l_point]), [
                set(fld(this, f_isDragging), send(l_rtsFormInput, jm_processSticky, [send(this, jm_getSelectedRtsLayer, []), send(this, jm_getRtsPlayerLayerInterface, []), l_layerManager, l_point]))], [])], [
            if(eq(l_motionGestureInput, fld(this, f_RELEASED)), [
            local(l_point, send(l_motionGestureEvent, jm_getCurrentPoint, [])),
            if(send(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getCurrentScrollSelectionForm, []), jm_isInForm, [l_point]), [
                do(send(l_rtsFormInput, jm_processAtPoint, [send(this, jm_getSelectedRtsLayer, []), send(this, jm_getRtsPlayerLayerInterface, []), l_layerManager, l_point]))], [
                if(send(l_rtsFormInput, jm_isStickyItemSelected, []), [
                local(l_previousRtsFormInput, l_rtsFormInput),
                do(send(this, jm_select, [l_motionGestureEvent])),
                do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_selectAllPreselected, [])),
                do(send(l_previousRtsFormInput, jm_processAtPoint, [send(this, jm_getSelectedRtsLayer, []), send(this, jm_getRtsPlayerLayerInterface, []), l_layerManager, l_point])),
                do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_deselectAllPreselected, []))], [
                do(send(this, jm_select, [l_motionGestureEvent]))])]),
            do(send(l_rtsFormInput, jm_setStickyItemSelected, [false])),
            do(send(l_rtsFormInput, jm_setSelectedStickyItem, [scall('JcABCustomItem', jm_getNullInstance, [])])),
            do(send(l_rtsFormInput, jm_setSelectedStickyItemIndex, [neg(i, 1)])),
            ret(true)], [])]),
        ret(false)]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_makeSelection, [],
    [nop,
        local(l_rtsLayerList, fld(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getPlayerOwnedRTSLayers, []), f_rtsLayerList)),
        local(l_rectX1, send(fld(this, f_startPoint), jm_getX, [])),
        local(l_rectY1, send(fld(this, f_startPoint), jm_getY, [])),
        local(l_rectX2, send(fld(this, f_endPoint), jm_getX, [])),
        local(l_rectY2, send(fld(this, f_endPoint), jm_getY, [])),
        if(cmp(gt, l_rectX1, l_rectX2), [
            set(l_rectX2, l_rectX1),
            set(l_rectX1, send(fld(this, f_endPoint), jm_getX, []))], []),
        if(cmp(gt, l_rectY1, l_rectY2), [
            set(l_rectY2, l_rectY1),
            set(l_rectY1, send(fld(this, f_endPoint), jm_getY, []))], []),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_AT)])),
        do(send(l_stringBuffer, jm_appendint, [l_rectX1])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SPACE)])),
        do(send(l_stringBuffer, jm_appendint, [l_rectY1])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SPACE)])),
        do(send(l_stringBuffer, jm_appendint, [l_rectX2])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_SPACE)])),
        do(send(l_stringBuffer, jm_appendint, [l_rectY2])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD)])),
        local(l_rtsLayer, null),
        for([local(l_index, bin(i, sub, send(l_rtsLayerList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_rtsLayer, send(l_rtsLayerList, jm_get, [l_index])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            local(l_viewPosition, send(l_rtsLayer, jm_getViewPosition, [])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_POSSIBLE)])),
            do(send(l_stringBuffer, jm_append, [send(l_rtsLayer, jm_getName, [])])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_AT)])),
            do(send(l_stringBuffer, jm_appendint, [bin(i, add, send(l_viewPosition, jm_getX, []), send(l_rtsLayer, jm_getHalfWidth, []))])),
            do(send(l_stringBuffer, jm_append, [fld(this, f_SPACE)])),
            do(send(l_stringBuffer, jm_appendint, [bin(i, add, send(l_viewPosition, jm_getY, []), send(l_rtsLayer, jm_getHalfHeight, []))])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_METHOD)])),
            if(send(fld(this, f_rectangleCollisionUtil), jm_isInside, [l_rectX1, l_rectY1, l_rectX2, l_rectY2, bin(i, add, send(l_viewPosition, jm_getX, []), send(l_rtsLayer, jm_getHalfWidth, [])), bin(i, add, send(l_viewPosition, jm_getY, []), send(l_rtsLayer, jm_getHalfHeight, []))]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_ADDING)]), jm_append, [send(l_rtsLayer, jm_getName, [])]), jm_toString, []), this, fld(this, f_METHOD)])),
                do(send(l_rtsLayer, jm_select, [])),
                do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_addSelectedRTSLayer, [l_rtsLayer]))], [])]),
        local(l_gameLayer, send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_getLastSelectedRtsLayer, [])),
        if(ne(l_gameLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            local(l_lastRTSLayer, l_gameLayer),
            if(ne(send(l_lastRTSLayer, jm_getScrollSelectionForm, []), scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, [])), [
                do(send(this, jm_updateForm, [send(l_lastRTSLayer, jm_getScrollSelectionForm, []), send(l_lastRTSLayer, jm_getRTSFormInput, [])])),
                do(send(this, jm_setSelectedRtsLayer, [l_lastRTSLayer]))], [])], []),
        do(send(this, jm_updatePaintable, []))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_processSelectionBoxMotionInput, [l_layerManager],
    [nop,
        for([local(l_index, bin(i, sub, send(send(this, jm_getMotionGestureInputList, []), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_motionGestureEvent, send(send(this, jm_getMotionGestureInputList, []), jm_get, [l_index])),
            local(l_motionGestureInput, send(l_motionGestureEvent, jm_getMotionGesture, [])),
            local(l_point, send(l_motionGestureEvent, jm_getCurrentPoint, [])),
            if(eq(l_motionGestureInput, fld(fld(this, f_touchMotionGestureFactory), f_PRESSED)), [
                set(fld(this, f_startPoint), l_point),
                set(fld(this, f_endPoint), l_point)], [
                if(eq(l_motionGestureInput, fld(fld(this, f_touchMotionGestureFactory), f_RELEASED)), [
                set(fld(this, f_endPoint), l_point),
                do(send(this, jm_makeSelection, [])),
                set(fld(this, f_startPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
                set(fld(this, f_endPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO))], [
                set(fld(this, f_endPoint), l_point)])])])]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_processMotionInput, [l_layerManager],
    [nop,
        if(any([and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcRTSPlayerGameInput', jm_processMotionInput, [l_layerManager]))], []),
        if(cmp(gt, send(send(this, jm_getMotionGestureInputList, []), jm_size, []), 0), [
            local(l_endDrag, send(this, jm_processDraggingMotionInput, [l_layerManager])),
            if(not(fld(this, f_isDragging)), [
                do(send(this, jm_processSelectionBoxMotionInput, [l_layerManager]))], []),
            if(l_endDrag, [
                set(fld(this, f_isDragging), false)], [])], []),
        do(send(send(this, jm_getMotionGestureInputList, []), jm_clear, []))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_setSelectedRtsFormInput, [l_selectedRtsFormInput],
    [nop,
        if(any([and(ne(l_selectedRtsFormInput, null), not(inst(l_selectedRtsFormInput, 'JcRTSFormInput')))]), [ret(sup(this, 'JcRTSPlayerGameInput', jm_setSelectedRtsFormInput, [l_selectedRtsFormInput]))], []),
        local(l_logUtil, scall('JcLogUtil', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_selectedRtsFormInput])]), jm_toString, []), this, "setSelectedRtsFormInput"])),
        do(sup(this, 'JcRTSPlayerGameInput', jm_setSelectedRtsFormInput, [l_selectedRtsFormInput])),
        do(send(this, jm_setSelectedRtsLayer, [scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])]))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_updateFormForLayer, [l_rtsLayer],
    [nop,
        local(l_scrollSelectionForm, send(l_rtsLayer, jm_getScrollSelectionForm, [])),
        if(and(ne(l_scrollSelectionForm, scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, [])), eq(idx(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getGroupInterface, []), 0), idx(send(l_rtsLayer, jm_getGroupInterface, []), 0))), [
            do(send(this, jm_updateForm, [l_scrollSelectionForm, send(l_rtsLayer, jm_getRTSFormInput, [])])),
            do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_setSelectedRTSLayer, [scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])])),
            do(send(this, jm_setSelectedRtsLayer, [l_rtsLayer]))], [
            do(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_setCurrentScrollSelectionForm, [send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getBuildingScrollSelectionForm, [])])),
            do(send(this, jm_setSelectedRtsFormInput, [send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getRTSFormInput, [])])),
            do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_setSelectedRTSLayer, [scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])]))])]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_updateForm, [l_scrollSelectionForm, l_rtfFormInput],
    [nop,
        do(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_setCurrentScrollSelectionForm, [l_scrollSelectionForm])),
        do(send(this, jm_setSelectedRtsFormInput, [l_rtfFormInput]))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_setSelectedRTSLayer, [l_rtSLayer, l_geographicMapCellPosition],
    [nop,
        if(any([and(ne(l_rtSLayer, null), not(inst(l_rtSLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_geographicMapCellPosition, null), not(inst(l_geographicMapCellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcRTSPlayerGameInput', jm_setSelectedRTSLayer, [l_rtSLayer, l_geographicMapCellPosition]))], []),
        if(and(ne(l_rtSLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), ne(idx(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getGroupInterface, []), 0), idx(send(l_rtSLayer, jm_getGroupInterface, []), 0))), [
            do(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_notYoursGameNotificationEvent)])),
            ret], []),
        local(l_gameCanvas, send(this, jm_getGameCanvas, [])),
        if(ne(l_rtSLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            do(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_add, [scall('JcSelectBuildingSound', jm_getInstance, [])])),
            local(l_rtsLayer, l_rtSLayer),
            do(send(l_rtsLayer, jm_select, [])),
            do(send(this, jm_updateFormForLayer, [l_rtsLayer])),
            if(eq(send(l_gameCanvas, jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE)), [
                if(send(l_rtsLayer, jm_isSelfUpgradeable, []), [
                    do(send(l_gameCanvas, jm_updateCurrentTouchInputFactory, [new('JcRTSTouchButtonsBuilder', [])]))], [
                    do(send(l_gameCanvas, jm_updateCurrentTouchInputFactory, [new('JcNoBuildingSelectedTouchButtonsBuilder', [])]))])], [
                local(l_endLevelTouchButtonsBuilder, new('JcEndLevelTouchButtonsBuilder', [])),
                if(ne(fld(this, f_touchButtonsBuilderFactory), null), [
                    do(send(l_endLevelTouchButtonsBuilder, jm_add, [send(fld(this, f_touchButtonsBuilderFactory), jm_getInstance, [])]))], []),
                do(send(l_gameCanvas, jm_updateCurrentTouchInputFactory, [l_endLevelTouchButtonsBuilder]))])], [
            do(send(fld(this, f_logUtil), jm_putF, ["Set Player Default Form", this, "setSelectedRTSLayer"])),
            do(send(send(this, jm_getRtsPlayerLayerInterface, []), jm_setCurrentScrollSelectionForm, [send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getBuildingScrollSelectionForm, [])])),
            do(send(this, jm_setSelectedRtsFormInput, [send(send(this, jm_getRtsPlayerLayerInterface, []), jm_getRTSFormInput, [])])),
            do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_setSelectedRTSLayer, [scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])])),
            if(eq(send(l_gameCanvas, jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE)), [
                do(send(l_gameCanvas, jm_updateCurrentTouchInputFactory, [new('JcNoBuildingSelectedTouchButtonsBuilder', [])]))], [
                local(l_endLevelNoBuildingSelectedTouchButtonsBuilder, new('JcEndLevelNoBuildingSelectedTouchButtonsBuilder', [])),
                if(ne(fld(this, f_touchButtonsBuilderFactory), null), [
                    do(send(l_endLevelNoBuildingSelectedTouchButtonsBuilder, jm_add, [send(fld(this, f_touchButtonsBuilderFactory), jm_getInstance, [])]))], []),
                do(send(l_gameCanvas, jm_updateCurrentTouchInputFactory, [l_endLevelNoBuildingSelectedTouchButtonsBuilder]))])]),
        do(send(send(this, jm_getSelectedRtsFormInput, []), jm_setSelectedGeographicCellPosition, [l_geographicMapCellPosition])),
        do(send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_setSelectedRTSLayer, [l_rtSLayer])),
        do(send(this, jm_updatePaintable, []))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_updatePaintable, [],
    [nop,
        local(l_list, send(send(this, jm_getSelectedBuildingPlayerGameInput, []), jm_getSelectedBasicArrayList, [])),
        if(cmp(gt, send(l_list, jm_size, []), 1), [
            local(l_geographicMapCompositeInterface, send(this, jm_getGameCanvas, [])),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            do(send(fld(this, f_multiSelectPaintable), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
            do(send(fld(this, f_multiSelectPaintable), jm_update, [l_list])),
            do(send(send(this, jm_getRTSLayerInfoPaintable, []), jm_updateRTSLayerInfoSelection, [fld(this, f_multiSelectPaintable)]))], [
            if(eq(send(l_list, jm_size, []), 1), [
            local(l_rtsLayer, send(l_list, jm_get, [0])),
            do(send(send(this, jm_getRTSLayerInfoPaintable, []), jm_updateRTSLayerInfoSelection, [send(l_rtsLayer, jm_createHudPaintable, [])]))], [
            do(send(send(this, jm_getRTSLayerInfoPaintable, []), jm_updateRTSLayerInfoInit, [scall('JcNullInitUpdatePaintable', jm_getInstance, [])]))])])]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcRTSPlayerGameInput', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcRTSPlayerGameInput', jm_paint, [l_graphics])),
        if(and(ne(fld(this, f_startPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)), ne(fld(this, f_endPoint), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO))), [
            do(send(l_graphics, jm_setColor, [send(fld(scall('JcBasicColorFactory', jm_getInstance, []), f_RED), jm_intValue, [])])),
            local(l_rectX1, send(fld(this, f_startPoint), jm_getX, [])),
            local(l_rectY1, send(fld(this, f_startPoint), jm_getY, [])),
            local(l_rectX2, send(fld(this, f_endPoint), jm_getX, [])),
            local(l_rectY2, send(fld(this, f_endPoint), jm_getY, [])),
            if(cmp(gt, l_rectX1, l_rectX2), [
                set(l_rectX2, l_rectX1),
                set(l_rectX1, send(fld(this, f_endPoint), jm_getX, []))], []),
            if(cmp(gt, l_rectY1, l_rectY2), [
                set(l_rectY2, l_rectY1),
                set(l_rectY1, send(fld(this, f_endPoint), jm_getY, []))], []),
            do(send(l_graphics, jm_drawRect, [l_rectX1, l_rectY1, bin(i, sub, l_rectX2, l_rectX1), bin(i, sub, l_rectY2, l_rectY1)]))], [])]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_onMotionGestureEvent, [l_motionGestureEvent],
    [nop,
        do(send(send(this, jm_getMotionGestureInputList, []), jm_add, [l_motionGestureEvent]))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_onScrolledMotionGestureEvent, [l_motionGestureEvent],
    [nop]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_getSelectedRtsLayer, [],
    [nop,
        ret(fld(this, f_selectedRtsLayer))]).

    
jmethod('JcHumanRTSPlayerGameInput', i, jm_setSelectedRtsLayer, [l_selectedRtsLayer],
    [nop,
        set(fld(this, f_selectedRtsLayer), l_selectedRtsLayer)]).

