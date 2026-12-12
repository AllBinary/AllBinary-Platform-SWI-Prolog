% Generated Code Do Not Modify

jclass('JcBuildingRTSFormInput', 'JcRTSFormInput', [], [f_isUnitProducer = false, f_buildOnPathGameNotificationEvent = null, f_spotTakenGameNotificationEvent = null, f_selectBuildSpotGameNotificationEvent = null, f_roadCollisionGameNotificationEvent = null, f_noMoneyGameNotificationEvent = null, f_buildingCollisionGameNotificationEvent = null, f_structureToCloseCollisionGameNotificationEvent = null, f_buildingGameNotificationEvent = null, f_mapEdgeGameNotificationEvent = null, f_dropCellPositionHistory = null], [], 'org.allbinary.game.input.form', class).

jmethod('JcBuildingRTSFormInput', s, jclinit, [],
    [nop,
        do(scall('JcRTSFormInput', jclinit, []))]).

    
jmethod('JcBuildingRTSFormInput', s, jnew, [l_groupInterface, l_isUnitProducer],
    [ret(alloc('JcBuildingRTSFormInput', jinit_JcBuildingRTSFormInput, [l_groupInterface, l_isUnitProducer], false))]).

jmethod('JcBuildingRTSFormInput', i, jinit_JcBuildingRTSFormInput, [l_groupInterface, l_isUnitProducer],
    [nop,
        do(nv(this, 'JcRTSFormInput', jinit_JcRTSFormInput, [l_groupInterface])),
        set(fld(this, f_dropCellPositionHistory), scall('JcDropCellPositionHistory', jm_getInstance, [])),
        set(fld(this, f_isUnitProducer), l_isUnitProducer),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_buildOnPathGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_BUILD_ON_PATH), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_spotTakenGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_SPOT_TAKEN), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_selectBuildSpotGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_SELECT_BUILD_SPOT), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_roadCollisionGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_ROAD_COLLISION), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_noMoneyGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NO_MONEY), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_buildingCollisionGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_BUILDING_COLLISION), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_structureToCloseCollisionGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_STRUCTURE_TO_CLOSE), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_buildingGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_BUILDING), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_mapEdgeGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_MAP_EDGE), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcBuildingRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_buildOnPathGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_spotTakenGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_selectBuildSpotGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_roadCollisionGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_noMoneyGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_buildingCollisionGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_structureToCloseCollisionGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_buildingGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_mapEdgeGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcBuildingRTSFormInput', i, jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex]))], []),
        do(sup(this, 'JcRTSFormInput', jm_process, [l_layerManager])),
        do(send(this, jm_buildFromMotionInput, [l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex]))]).

    
jmethod('JcBuildingRTSFormInput', i, jm_isPositionBlocked, [],
    [nop,
        ret(send(fld(this, f_dropCellPositionHistory), jm_isCellPositionWithDrop, [send(this, jm_getSelectedGeographicCellPosition, [])]))]).

    
jmethod('JcBuildingRTSFormInput', i, jm_isDemoLocked, [l_item],
    [nop,
        local(l_factoryItem, l_item),
        local(l_layerInterfaceFactoryInterface, send(l_factoryItem, jm_getLayerInterfaceFactoryInterface, [])),
        if(and(send(scall('JcLockedUtil', jm_getInstance, []), jm_isLocked, []), send(l_layerInterfaceFactoryInterface, jm_isDemoLocked, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBuildingRTSFormInput', i, jm_buildFromMotionInput, [l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, "buildFromMotionInput"])),
        if(eq(l_layerManager, null), [
            throw(new('JcRuntimeException', []))], []),
        local(l_geographicMapCompositeInterface, l_layerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        if(send(this, jm_isDemoLocked, [l_item]), [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            do(send(scall('JcLockedFeatureNotificationUtil', jm_getInstance, []), jm_fireWithColor, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
            ret], []),
        local(l_geographicMapCellPosition, send(this, jm_getSelectedGeographicCellPosition, [])),
        if(ne(l_geographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
            if(not(send(this, jm_isPositionBlocked, [])), [
                local(l_geographicMapCellType, send(l_geographicMapInterface, jm_getCellTypeAt, [l_geographicMapCellPosition])),
                local(l_raceTrackGeographicMapCellTypeFactory, send(l_geographicMapInterface, jm_getGeographicMapCellTypeFactory, [])),
                if(not(send(l_raceTrackGeographicMapCellTypeFactory, jm_isPath, [l_geographicMapCellType])), [
                    if(eq(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
                        set(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), send(this, jm_getInstance, [l_layerManager, l_item, l_geographicMapCellPosition]))], [
                        local(l_positionedLayer, idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex)),
                        local(l_cellPoint, send(l_geographicMapCellPosition, jm_getPoint, [])),
                        do(send(l_positionedLayer, jm_setPosition, [send(l_cellPoint, jm_getX, []), send(l_cellPoint, jm_getY, []), send(l_cellPoint, jm_getZ, [])])),
                        do(send(fld(l_positionedLayer, f_geographicMapCellPositionAreaBase), jm_update, [l_geographicMapInterface]))]),
                    local(l_rtsLayer, idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex)),
                    do(send(this, jm_attemptBuild, [l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex]))], [
                    do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
                    if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                        do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_buildOnPathGameNotificationEvent)]))], [])])], [
                do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
                if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                    do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_spotTakenGameNotificationEvent)]))], [])])], [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_selectBuildSpotGameNotificationEvent)]))], [])])]).

    
jmethod('JcBuildingRTSFormInput', i, jm_attemptBuild, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Layer: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_layerInterface])]), jm_toString, []), this, "attemptBuild"])),
        local(l_geographicMapCellPositionArea, fld(l_layerInterface, f_geographicMapCellPositionAreaBase)),
        local(l_occupyList, send(l_geographicMapCellPositionArea, jm_getOccupyingGeographicMapCellPositionList, [])),
        if(not(send(this, jm_isBuildAttemptValid, [l_rtsPlayerLayerInterface, l_layerInterface])), [
            ret(false)], []),
        local(l_geographicMapCellType, null),
        for([local(l_index, bin(i, sub, send(l_occupyList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_geographicMapCompositeInterface, l_layerManager),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            set(l_geographicMapCellType, send(l_geographicMapInterface, jm_getCellTypeAt, [send(l_occupyList, jm_get, [l_index])])),
            local(l_raceTrackGeographicMapCellTypeFactory, send(l_geographicMapInterface, jm_getGeographicMapCellTypeFactory, [])),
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
            do(send(this, jm_add, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface])),
            ret(true)], [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_noMoneyGameNotificationEvent)]))], []),
            ret(false)])]).

    
jmethod('JcBuildingRTSFormInput', i, jm_isBuildAttemptValid, [l_rtsPlayerLayerInterface, l_layerInterface],
    [nop,
        local(l_geographicMapCellPositionArea, fld(l_layerInterface, f_geographicMapCellPositionAreaBase)),
        local(l_occupyList, send(l_geographicMapCellPositionArea, jm_getOccupyingGeographicMapCellPositionList, [])),
        if(send(fld(this, f_dropCellPositionHistory), jm_anyCellPositionWithDrop, [l_occupyList]), [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_buildingCollisionGameNotificationEvent)]))], []),
            ret(false)], []),
        if(and(fld(this, f_isUnitProducer), send(fld(this, f_dropCellPositionHistory), jm_anyCellPositionWithDrop, [send(l_geographicMapCellPositionArea, jm_getSurroundingGeographicMapCellPositionList, [])])), [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_structureToCloseCollisionGameNotificationEvent)]))], []),
            ret(false)], [
            if(send(this, jm_isSurroundingCellsOffMap, [l_layerInterface]), [
                do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
                if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                    do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_mapEdgeGameNotificationEvent)]))], []),
                ret(false)], [])]),
        ret(true)]).

    
jmethod('JcBuildingRTSFormInput', i, jm_add, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface],
    [nop,
        local(l_geographicMapCellPositionArea, fld(l_layerInterface, f_geographicMapCellPositionAreaBase)),
        local(l_occupyList, send(l_geographicMapCellPositionArea, jm_getOccupyingGeographicMapCellPositionList, [])),
        do(send(fld(this, f_dropCellPositionHistory), jm_addAll, [l_occupyList, l_layerInterface])),
        local(l_rtsPlayerGameInput, send(l_rtsPlayerLayerInterface, jm_getPlayerGameInput, [])),
        do(send(l_rtsPlayerGameInput, jm_setSelectedRTSLayer, [l_layerInterface, send(this, jm_getSelectedGeographicCellPosition, [])])),
        do(send(l_layerManager, jm_append, [l_layerInterface])),
        do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcBuildingSound', jm_getInstance, [])])),
        if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
            do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_buildingGameNotificationEvent)]))], [])]).

    
jmethod('JcBuildingRTSFormInput', i, jm_isSurroundingCellsOffMap, [l_layerInterface],
    [nop,
        local(l_geographicMapCellPositionArea, fld(l_layerInterface, f_geographicMapCellPositionAreaBase)),
        local(l_occupyList, send(l_geographicMapCellPositionArea, jm_getOccupyingGeographicMapCellPositionList, [])),
        local(l_surroundList, send(l_geographicMapCellPositionArea, jm_getSurroundingGeographicMapCellPositionList, [])),
        local(l_occupySize, send(l_occupyList, jm_size, [])),
        local(l_surroundSize, send(l_surroundList, jm_size, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["occupySize: "])),
        do(send(l_stringBuffer, jm_appendint, [l_occupySize])),
        do(send(l_stringBuffer, jm_append, [" surroundSize: "])),
        do(send(l_stringBuffer, jm_appendint, [l_surroundSize])),
        do(send(l_stringBuffer, jm_append, [" surroundList: "])),
        do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_surroundList])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "isSurroundingCellsOffMap"])),
        local(l_isSurroundOffMap, false),
        if(and(eq(l_occupySize, 1), ne(l_surroundSize, 8)), [
            set(l_isSurroundOffMap, true)], [
            if(and(eq(l_occupySize, 4), ne(l_surroundSize, 12)), [
            set(l_isSurroundOffMap, true)], [])]),
        if(or(eq(l_occupySize, 0), l_isSurroundOffMap), [
            ret(true)], [
            ret(false)])]).

