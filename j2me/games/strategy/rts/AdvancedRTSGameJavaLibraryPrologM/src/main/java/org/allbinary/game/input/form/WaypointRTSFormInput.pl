% Generated Code Do Not Modify

jclass('JcWaypointRTSFormInput', 'JcRTSFormInput', [], [f_WAYPOINT_EVENT = null, f_dragToSpotGameNotificationEvent = null, f_spotTakenGameNotificationEvent = null, f_buildingCollisionGameNotificationEvent = null, f_roadCollisionGameNotificationEvent = null, f_newWaypointGameNotificationEvent = null, f_noMoneyGameNotificationEvent = null, f_isPrimaryWaypointCreator = false, f_stickyAssociatedRtsLayer = null], [], 'org.allbinary.game.input.form', class).

jmethod('JcWaypointRTSFormInput', s, jclinit, [],
    [nop,
        do(scall('JcRTSFormInput', jclinit, []))]).

    
jmethod('JcWaypointRTSFormInput', s, jnew, [l_groupInterface, l_isPrimaryWaypointCreator],
    [ret(alloc('JcWaypointRTSFormInput', jinit_JcWaypointRTSFormInput, [l_groupInterface, l_isPrimaryWaypointCreator], false))]).

jmethod('JcWaypointRTSFormInput', i, jinit_JcWaypointRTSFormInput, [l_groupInterface, l_isPrimaryWaypointCreator],
    [nop,
        do(nv(this, 'JcRTSFormInput', jinit_JcRTSFormInput, [l_groupInterface])),
        set(fld(this, f_WAYPOINT_EVENT), new('JcRTSLayerEvent', [sf('JcNullRTSLayer', 'NULL_RTS_LAYER')])),
        set(fld(this, f_stickyAssociatedRtsLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')),
        set(fld(this, f_isPrimaryWaypointCreator), l_isPrimaryWaypointCreator),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_dragToSpotGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_DRAG_TO_SPOT), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_spotTakenGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_SPOT_TAKEN), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_buildingCollisionGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_BUILDING_COLLISION), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_roadCollisionGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_ROAD_COLLISION), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_newWaypointGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NEW_WAYPOINT), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_noMoneyGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NO_MONEY), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcWaypointRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_dragToSpotGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_spotTakenGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_buildingCollisionGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_roadCollisionGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_newWaypointGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_noMoneyGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcWaypointRTSFormInput', i, jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_point, null), not(inst(l_point, 'JcGPoint')))]), [ret(sup(this, 'JcRTSFormInput', jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point]))], []),
        do(sup(this, 'JcRTSFormInput', jm_process, [l_layerManager])),
        if(or(send(this, jm_isStickyItemSelected, []), eq(l_associatedRtsLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))), [
            if(and(send(this, jm_isStickyItemSelected, []), eq(l_associatedRtsLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))), [
                local(l_geographicMapCompositeInterface, l_layerManager),
                local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
                local(l_allBinaryTiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
                local(l_x, bin(i, add, send(l_point, jm_getX, []), send(l_allBinaryTiledLayer, jm_getXP, []))),
                local(l_y, bin(i, add, send(l_point, jm_getY, []), send(l_allBinaryTiledLayer, jm_getYP, []))),
                local(l_geographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXY, [l_x, l_y])),
                do(send(this, jm_processCellPosition, [l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition]))], [
                if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                    do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_dragToSpotGameNotificationEvent)]))], [])])], [
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_spotTakenGameNotificationEvent)]))], [])])]).

    
jmethod('JcWaypointRTSFormInput', i, jm_processCellPosition, [l_rtsPlayerLayerInterface, l_layerManager, l_geographicMapCellPosition],
    [nop,
        local(l_itemIndex, send(this, jm_getSelectedStickyItemIndex, [])),
        if(eq(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            set(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), send(this, jm_getInstance, [l_layerManager, send(this, jm_getSelectedStickyItem, []), l_geographicMapCellPosition]))], [
            local(l_cellPoint, send(l_geographicMapCellPosition, jm_getPoint, [])),
            local(l_rtsLayer, idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex)),
            do(send(l_rtsLayer, jm_setPosition, [send(l_cellPoint, jm_getX, []), send(l_cellPoint, jm_getY, []), send(l_rtsLayer, jm_getZP, [])])),
            local(l_geographicMapCompositeInterface, fld(l_rtsLayer, f_allBinaryGameLayerManagerP)),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            do(send(fld(l_rtsLayer, f_geographicMapCellPositionAreaBase), jm_update, [l_geographicMapInterface]))]),
        do(send(this, jm_attemptBuild, [l_rtsPlayerLayerInterface, l_layerManager, idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), l_itemIndex]))]).

    
jmethod('JcWaypointRTSFormInput', i, jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Set Sticking Item: "), str(l_item)), this, "processSticky"])),
        do(send(this, jm_setSelectedStickyItem, [l_item])),
        do(send(this, jm_setSelectedStickyItemIndex, [l_index])),
        do(send(this, jm_setStickyItemSelected, [true])),
        set(fld(this, f_stickyAssociatedRtsLayer), l_associatedRtsLayer),
        do(send(send(this, jm_getHashtable, []), jm_put, [sf('JcLayer', 'ID'), l_associatedRtsLayer]))]).

    
jmethod('JcWaypointRTSFormInput', i, jm_attemptBuild, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Layer: "), str(l_layerInterface)), this, "attemptBuild"])),
        if(eq(l_layerInterface, null), [
            do(send(fld(this, f_logUtil), jm_put, ["Layer was null", this, "attemptBuild", new('JcException', [])])),
            ret(false)], []),
        local(l_geographicMapCellPositionArea, fld(l_layerInterface, f_geographicMapCellPositionAreaBase)),
        local(l_list, send(l_geographicMapCellPositionArea, jm_getOccupyingGeographicMapCellPositionList, [])),
        if(or(send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_anyCellPositionWithDrop, [l_list]), send(scall('JcWaypointCellPositionHistory', jm_getInstance, []), jm_anyCellPositionWithDrop, [l_list])), [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_buildingCollisionGameNotificationEvent)]))], []),
            ret(false)], []),
        local(l_geographicMapCompositeInterface, l_layerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_raceTrackGeographicMapCellTypeFactory, send(l_geographicMapInterface, jm_getGeographicMapCellTypeFactory, [])),
        local(l_geographicMapCellType, null),
        for([local(l_index, send(l_list, jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            set(l_geographicMapCellType, send(l_geographicMapInterface, jm_getCellTypeAt, [send(l_list, jm_get, [l_index])])),
            if(send(l_raceTrackGeographicMapCellTypeFactory, jm_isPath, [l_geographicMapCellType]), [
                do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
                if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                    do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_roadCollisionGameNotificationEvent)]))], []),
                ret(false)], [])]),
        local(l_cost, send(l_layerInterface, jm_getCost, [])),
        local(l_capital, send(l_rtsPlayerLayerInterface, jm_getCapital, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Trying to Build: "])),
        do(send(l_stringBuffer, jm_append, [send(l_layerInterface, jm_getName, [])])),
        do(send(l_stringBuffer, jm_append, [" for: $"])),
        do(send(l_stringBuffer, jm_appendint, [l_cost])),
        do(send(l_stringBuffer, jm_append, [" with "])),
        do(send(l_stringBuffer, jm_appendint, [send(l_capital, jm_getTotalMoney, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "attemptBuild"])),
        if(cmp(le, l_cost, send(l_capital, jm_getTotalMoney, [])), [
            do(send(l_layerInterface, jm_construct, [l_rtsPlayerLayerInterface])),
            set(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])),
            do(send(l_capital, jm_removeMoney, [l_cost])),
            do(send(scall('JcWaypointCellPositionHistory', jm_getInstance, []), jm_addList, [l_list, l_layerInterface])),
            local(l_geographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXY, [send(l_layerInterface, jm_getXP, []), send(l_layerInterface, jm_getYP, [])])),
            local(l_waypointLayer, l_layerInterface),
            do(send(this, jm_addWayPoint, [l_waypointLayer])),
            local(l_rtsPlayerGameInput, send(l_rtsPlayerLayerInterface, jm_getPlayerGameInput, [])),
            do(send(l_rtsPlayerGameInput, jm_setSelectedRTSLayer, [l_layerInterface, l_geographicMapCellPosition])),
            local(l_advancedRTSPlayerLayerInterface, l_rtsPlayerLayerInterface),
            do(send(send(l_advancedRTSPlayerLayerInterface, jm_getAdvancedPlayerOwnedRTSLayers, []), jm_addWaypoint, [l_layerInterface])),
            do(send(l_layerManager, jm_append, [l_layerInterface])),
            local(l_waypointAvancedRTSGameLayer, l_waypointLayer),
            do(send(l_rtsPlayerLayerInterface, jm_add, [send(send(send(l_waypointAvancedRTSGameLayer, jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_getSound, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_newWaypointGameNotificationEvent)]))], []),
            ret(true)], [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_noMoneyGameNotificationEvent)]))], []),
            ret(false)])]).

    
jmethod('JcWaypointRTSFormInput', i, jm_addWayPoint, [l_layerInterface],
    [nop,
        local(l_stickyAssociatedAdvandedRtsLayer, fld(this, f_stickyAssociatedRtsLayer)),
        local(l_list, send(send(l_stickyAssociatedAdvandedRtsLayer, jm_getWaypointBehavior, []), jm_getOwnedWaypointList, [])),
        do(send(scall('JcRTSLayerUtil', jm_getInstance, []), jm_destroyAndClear, [l_list])),
        do(send(l_list, jm_add, [l_layerInterface])),
        if(fld(this, f_isPrimaryWaypointCreator), [
            do(send(scall('JcPrimaryWaypointHelper', jm_getInstance, []), jm_setWaypointLayer, [l_layerInterface]))], []),
        do(send(fld(this, f_WAYPOINT_EVENT), jm_setRtsLayer, [l_layerInterface])),
        do(send(scall('JcWaypointEventHandlerFactory', jm_getInstance, [idx(send(l_layerInterface, jm_getGroupInterface, []), 0)]), jm_fireEvent, [fld(this, f_WAYPOINT_EVENT)]))]).

