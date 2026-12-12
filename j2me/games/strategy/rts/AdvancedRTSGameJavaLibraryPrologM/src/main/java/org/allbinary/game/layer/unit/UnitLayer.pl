% Generated Code Do Not Modify

jclass('JcUnitLayer', 'JcAdvancedRTSGameLayer', ['JcBuildingEventListenerInterface', 'JcTrackingEventListenerInterface'], [f_basicColorFactory = null, f_groupCommonFactory = null, f_layerPartialCellPositionsUtil = null, f_layerDistanceUtil_UnitLayer = null, f_angleFactory = null, f_cellPositionFactory = null, f_maxResourceLoad = 0, f_vehicleProperties = null, f_accelerationBasicDecimal = null, f_decelerationBasicDecimal = null, f_trackingEvent = null, f_damageFloaters = null, f_damageFloatersPaintableInterface = null, f_healthBar = null, f_moveSoundInterface = null, f_initResourceAnimation = null, f_resourceAnimation = null, f_initPathAnimation = null, f_pathAnimation = null, f_captionAnimationHelper = null, f_decalAnimation = null, f_waypointLayerInterfaceFactoryInterface = null, f_resourceLoad = 0, f_weaponRange = 0, f_rtsLogHelper = null, f_rotationAnimationInterfaceP = null, f_movementAngle = null, f_steeringInsideGeographicMapCellPosition = null, f_sensorGeographicMapCellPositionList = null, f_CAPITAL_EVENT = null], ['partialPositionList' = null, 'SENSOR_RANGE_MULTIPLIER' = 0, 'MOVE' = null], 'org.allbinary.game.layer.unit', class).

jmethod('JcUnitLayer', s, jclinit, [],
    [nop,
        do(scall('JcAdvancedRTSGameLayer', jclinit, [])),
        set(sf('JcUnitLayer', 'partialPositionList'), new('JcBasicArrayListS', [4])),
        set(sf('JcUnitLayer', 'SENSOR_RANGE_MULTIPLIER'), 6),
        set(sf('JcUnitLayer', 'MOVE'), "Moving")]).

    
jmethod('JcUnitLayer', s, jnew, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_vehicleProperties, l_healthInterface, l_maxResourceLoad, l_moveSoundInterface, l_waypointLayerInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_decalAnimationInterfaceFactoryInterface, l_resourceAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_direction, l_x, l_y, l_z, l_viewPosition],
    [ret(alloc('JcUnitLayer', jinit_JcUnitLayer, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_vehicleProperties, l_healthInterface, l_maxResourceLoad, l_moveSoundInterface, l_waypointLayerInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_decalAnimationInterfaceFactoryInterface, l_resourceAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_direction, l_x, l_y, l_z, l_viewPosition], false))]).

jmethod('JcUnitLayer', i, jinit_JcUnitLayer, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_vehicleProperties, l_healthInterface, l_maxResourceLoad, l_moveSoundInterface, l_waypointLayerInterfaceFactoryInterface, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_decalAnimationInterfaceFactoryInterface, l_resourceAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_direction, l_x, l_y, l_z, l_viewPosition],
    [nop,
        do(nv(this, 'JcAdvancedRTSGameLayer', jinit_JcAdvancedRTSGameLayer, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, new('JcWaypointRTSFormInput', [l_groupInterface, true]), l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_groupCommonFactory), scall('JcGroupCommonFactory', jm_getInstance, [])),
        set(fld(this, f_layerPartialCellPositionsUtil), scall('JcLayerPartialCellPositionsUtil', jm_getInstance, [])),
        set(fld(this, f_layerDistanceUtil_UnitLayer), scall('JcLayerDistanceUtil', jm_getInstance, [])),
        set(fld(this, f_angleFactory), scall('JcAngleFactory', jm_getInstance, [])),
        set(fld(this, f_cellPositionFactory), scall('JcCellPositionFactory', jm_getInstance, [])),
        set(fld(this, f_accelerationBasicDecimal), new('JcBasicDecimal', [1600])),
        set(fld(this, f_decelerationBasicDecimal), new('JcBasicDecimal', [neg(i, 1000)])),
        set(fld(this, f_resourceAnimation), send(scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_pathAnimation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_captionAnimationHelper), new('JcCaptionAnimationHelper', [send(send(scall('JcFeaturedAnimationInterfaceFactoryInterfaceFactory', jm_getInstance, []), jm_get, [fld(scall('JcLayerCaptionResources', jm_getInstance, []), f_RESOURCE)]), jm_getInstance, [0]), neg(i, 23), neg(i, 25), 6, 0])),
        set(fld(this, f_resourceLoad), 0),
        set(fld(this, f_rtsLogHelper), scall('JcRTSLayerLogHelper', jm_getInstance, [])),
        set(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_NOT_ANGLE)),
        set(fld(this, f_steeringInsideGeographicMapCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_sensorGeographicMapCellPositionList), new('JcBasicArrayListD', [])),
        set(fld(this, f_CAPITAL_EVENT), new('JcCapitalEvent', [this])),
        do(send(this, jm_setCollidableInferface, [new('JcCollidableUnitBehavior', [true])])),
        set(fld(this, f_waypointLayerInterfaceFactoryInterface), l_waypointLayerInterfaceFactoryInterface),
        set(fld(this, f_maxResourceLoad), send(l_maxResourceLoad, jm_shortValue, [])),
        set(fld(this, f_moveSoundInterface), l_moveSoundInterface),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_DAMAGE_FLOATERS)]), [
            set(fld(this, f_damageFloaters), new('JcPtsDamageFloaters', [this])),
            set(fld(this, f_damageFloatersPaintableInterface), fld(this, f_damageFloaters))], [
            set(fld(this, f_damageFloatersPaintableInterface), scall('JcNullPaintable', jm_getInstance, [])),
            set(fld(this, f_damageFloaters), new('JcDamageFloaters', []))]),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_HEALTH_BARS)]), [
            set(fld(this, f_healthBar), new('JcHealthBar', [this, send(this, jm_getHealthInterface, []), new('JcHealthBarTwodAnimation', [this, fld(scall('JcBasicHudFactory', jm_getInstance, []), f_BOTTOMLEFT)]), neg(i, 1)]))], [
            set(fld(this, f_healthBar), scall('JcNullPaintable', jm_getInstance, []))]),
        set(fld(this, f_decalAnimation), send(l_decalAnimationInterfaceFactoryInterface, jm_getInstance, [0])),
        set(fld(this, f_initResourceAnimation), send(l_resourceAnimationInterfaceFactoryInterface, jm_getInstance, [0])),
        do(send(fld(this, f_initResourceAnimation), jm_setFrameByDirection, [l_direction])),
        do(send(fld(this, f_decalAnimation), jm_setFrameByDirection, [l_direction])),
        set(fld(this, f_rotationAnimationInterfaceP), fld(this, f_indexedButShouldBeRotationAnimationInterface)),
        do(send(fld(this, f_rotationAnimationInterfaceP), jm_setFrameByDirection, [l_direction])),
        do(send(this, jm_setMaxLevel, [12])),
        set(fld(this, f_vehicleProperties), l_vehicleProperties),
        set(fld(this, f_trackingEvent), new('JcTrackingEvent', [this])),
        set(fld(this, f_initPathAnimation), new('JcPathAnimation', [this, scall('JcLinePathRelativeAnimation', jm_getInstance, [])]))]).

    
jmethod('JcUnitLayer', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        do(send(fld(this, f_initPathAnimation), jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))]).

    
jmethod('JcUnitLayer', i, jm_updateWaypointBehavior, [l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcAdvancedRTSGameLayer', jm_updateWaypointBehavior, [l_geographicMapInterface]))], []),
        local(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        do(send(l_hashtable, jm_put, [fld(fld(this, f_groupCommonFactory), f_ID), send(this, jm_getGroupInterface, [])])),
        do(send(l_hashtable, jm_put, [sf('JcLayer', 'ID'), this])),
        do(send(l_hashtable, jm_put, [sf('JcAllBinaryGameLayerManager', 'ID'), fld(this, f_allBinaryGameLayerManagerP)])),
        do(send(this, jm_setWaypointBehavior, [new('JcUnitWaypointBehavior2', [this, send(fld(this, f_waypointLayerInterfaceFactoryInterface), jm_getNextInstance, [l_hashtable, fld(this, f_x), fld(this, f_y), fld(this, f_z)])])])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_waypoint, cond(scall('JcJ2MEUtil', jm_isHTML, []), new('JcMultipassNoCacheWaypoint', [this, scall('JcAttackSound', jm_getInstance, [])]), new('JcNoCacheWaypoint', [this, scall('JcAttackSound', jm_getInstance, [])]))),
        do(send(send(this, jm_getWaypointBehavior, []), jm_setWaypoint, [l_waypoint])),
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_updateWaypointBehavior, [l_geographicMapInterface])),
        do(send(this, jm_initRangeHack, []))]).

    
jmethod('JcUnitLayer', i, jm_construct, [l_rtsPlayerLayerInterface],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_construct, [l_rtsPlayerLayerInterface])),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        do(send(scall('JcWaypointEventHandlerFactory', jm_getInstance, [idx(send(this, jm_getGroupInterface, []), 0)]), jm_addListenerInterface, [send(this, jm_getUnitWaypointBehavior, [])])),
        do(send(scall('JcBuildingEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        do(send(send(this, jm_getUnitWaypointBehavior, []), jm_setCurrentPathGeographicMapCellPosition, [send(this, jm_getCurrentGeographicMapCellPosition, [])])),
        do(send(this, jm_updateSensorGeographicMapCellPositionList, [])),
        do(send(send(this, jm_getUnitWaypointBehavior, []), jm_setLastPathGeographicMapCellPosition, [send(send(this, jm_getUnitWaypointBehavior, []), jm_getCurrentPathGeographicMapCellPosition, [])]))]).

    
jmethod('JcUnitLayer', i, jm_updateSensorGeographicMapCellPositionList, [],
    [nop,
        if(send(scall('JcVisibleCellPositionsSingleton', jm_getInstance, []), jm_shouldProcess, []), [
            local(l_currentGeographicMapCellPosition, send(this, jm_getCurrentGeographicMapCellPosition, [])),
            do(send(fld(this, f_sensorGeographicMapCellPositionList), jm_clear, [])),
            do(send(fld(this, f_sensorGeographicMapCellPositionList), jm_add, [l_currentGeographicMapCellPosition])),
            local(l_sensorRange, bin(i, mul, fld(this, f_weaponRange), sf('JcUnitLayer', 'SENSOR_RANGE_MULTIPLIER'))),
            local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
            local(l_totalCells, bin(i, div, bin(i, div, l_sensorRange, send(l_tiledLayer, jm_getCellHeight, [])), 2)),
            local(l_geographicMapCellPositionFactory, send(l_geographicMapInterface, jm_getGeographicMapCellPositionFactory, [])),
            local(l_column, send(l_currentGeographicMapCellPosition, jm_getColumn, [])),
            local(l_row, send(l_currentGeographicMapCellPosition, jm_getRow, [])),
            local(l_lastColumn, bin(i, add, l_column, l_totalCells)),
            local(l_lastRow, bin(i, add, l_row, l_totalCells)),
            if(cmp(gt, l_lastColumn, send(l_tiledLayer, jm_getColumns, [])), [
                set(l_lastColumn, send(l_tiledLayer, jm_getColumns, []))], []),
            if(cmp(gt, l_lastRow, send(l_tiledLayer, jm_getRows, [])), [
                set(l_lastRow, send(l_tiledLayer, jm_getRows, []))], []),
            local(l_firstColumn, bin(i, sub, l_column, l_totalCells)),
            local(l_firstRow, bin(i, sub, l_row, l_totalCells)),
            if(cmp(lt, l_firstColumn, 0), [
                set(l_firstColumn, 0)], []),
            if(cmp(lt, l_firstRow, 0), [
                set(l_firstRow, 0)], []),
            for([local(l_index, bin(i, sub, l_lastColumn, 1))], cmp(ge, l_index, l_firstColumn), [do(pre(l_index, i, -1))], [
                for([local(l_index2, bin(i, sub, l_lastRow, 1))], cmp(ge, l_index2, l_firstRow), [do(pre(l_index2, i, -1))], [
                    local(l_geographicMapCellPosition, send(l_geographicMapCellPositionFactory, jm_getAt, [l_index, l_index2])),
                    if(not(send(fld(this, f_sensorGeographicMapCellPositionList), jm_contains, [l_geographicMapCellPosition])), [
                        do(send(fld(this, f_sensorGeographicMapCellPositionList), jm_add, [l_geographicMapCellPosition]))], [])])])], [])]).

    
jmethod('JcUnitLayer', i, jm_getSensorGeographicMapCellPositionList, [],
    [nop,
        ret(fld(this, f_sensorGeographicMapCellPositionList))]).

    
jmethod('JcUnitLayer', i, jm_select, [],
    [nop,
        set(fld(this, f_pathAnimation), fld(this, f_initPathAnimation)),
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_select, []))]).

    
jmethod('JcUnitLayer', i, jm_deselect, [],
    [nop,
        set(fld(this, f_pathAnimation), send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_deselect, []))]).

    
jmethod('JcUnitLayer', i, jm_setSelected, [l_selected],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_setSelected, [l_selected])),
        if(l_selected, [
            if(fld(this, f_debug), [
                set(fld(this, f_rtsLogHelper), scall('JcRTSLayerSelectedLogHelper', jm_getInstance, []))], []),
            set(fld(this, f_rtsLayer2LogHelper), scall('JcRTSLayer2SelectedLogHelper', jm_getInstance, []))], [
            if(fld(this, f_debug), [
                set(fld(this, f_rtsLogHelper), scall('JcRTSLayerLogHelper', jm_getInstance, []))], []),
            set(fld(this, f_rtsLayer2LogHelper), scall('JcRTSLayer2LogHelper', jm_getInstance, []))])]).

    
jmethod('JcUnitLayer', i, jm_setClosestGeographicMapCellHistory, [l_pathsList],
    [nop,
        do(send(fld(this, f_rtsLogHelper), jm_setClosestGeographicMapCellHistory, [this, l_pathsList])),
        local(l_closestIndex, neg(i, 1)),
        local(l_shortestDistance, sf('JcInteger', 'MAX_VALUE')),
        local(l_currentDistance, sf('JcInteger', 'MAX_VALUE')),
        for([local(l_index, bin(i, sub, send(l_pathsList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_geographicMapCellPositionBasicArrayList, send(l_pathsList, jm_get, [l_index])),
            local(l_geographicMapCellPosition, send(l_geographicMapCellPositionBasicArrayList, jm_get, [bin(i, sub, send(l_geographicMapCellPositionBasicArrayList, jm_size, []), 1)])),
            set(l_currentDistance, send(fld(this, f_layerDistanceUtil_UnitLayer), jm_getDistanceAt, [this, send(l_geographicMapCellPosition, jm_getMidPoint, [])])),
            if(cmp(lt, l_currentDistance, l_shortestDistance), [
                set(l_shortestDistance, l_currentDistance),
                set(l_closestIndex, l_index)], [])]),
        if(cmp(ge, l_closestIndex, 0), [
            local(l_geographicMapCellPositionBasicArrayList, send(l_pathsList, jm_get, [l_closestIndex])),
            local(l_geographicMapCellPosition, send(l_geographicMapCellPositionBasicArrayList, jm_get, [0])),
            do(send(this, jm_teleportTo, [l_geographicMapCellPosition]))], [])]).

    
jmethod('JcUnitLayer', i, jm_init, [l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList],
    [nop,
        do(send(l_geographicMapCellHistory, jm_trackAll, [l_geographicMapCellPositionBasicArrayList]))]).

    
jmethod('JcUnitLayer', i, jm_onMovement, [l_trackingEvent],
    [nop,
        try([
            local(l_layerInterface, send(l_trackingEvent, jm_getLayerInterface, [])),
            if(ne(idx(send(l_layerInterface, jm_getGroupInterface, []), 0), idx(send(this, jm_getGroupInterface, []), 0)), [
                do(send(send(send(this, jm_getUnitWaypointBehavior, []), jm_getPossibleTargetList, []), jm_add, [l_layerInterface])),
                do(send(l_layerInterface, jm_onMovementFound, [send(this, jm_getTrackingEvent, [])]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onMovement", l_e]))])], none)]).

    
jmethod('JcUnitLayer', i, jm_onMovementFound, [l_trackingEvent],
    [nop,
        local(l_layerInterface, send(l_trackingEvent, jm_getLayerInterface, [])),
        if(ne(idx(send(l_layerInterface, jm_getGroupInterface, []), 0), idx(send(this, jm_getGroupInterface, []), 0)), [
            do(send(send(send(this, jm_getUnitWaypointBehavior, []), jm_getPossibleTargetList, []), jm_add, [l_layerInterface]))], [])]).

    
jmethod('JcUnitLayer', i, jm_initRangeHack, [],
    [nop,
        local(l_basicWeaponPart, idx(send(this, jm_getPartInterfaceArray, []), 0)),
        local(l_weaponProperties, send(l_basicWeaponPart, jm_getWeaponProperties, [])),
        set(fld(this, f_weaponRange), send(l_weaponProperties, jm_getRange, [])),
        set(fld(this, f_initRangeAnimation), scall('JcAdjustedCircleAnimation', jm_createW, [fld(this, f_weaponRange), fld(this, f_weaponRange), send(this, jm_getWidth, []), fld(fld(this, f_basicColorFactory), f_GREEN)])),
        local(l_sensorRange, bin(i, mul, fld(this, f_weaponRange), sf('JcUnitLayer', 'SENSOR_RANGE_MULTIPLIER'))),
        set(fld(this, f_initSensorRangeAnimation), scall('JcAdjustedCircleAnimation', jm_createW, [l_sensorRange, l_sensorRange, send(this, jm_getWidth, []), fld(fld(this, f_basicColorFactory), f_RED)])),
        do(send(send(this, jm_getUnitWaypointBehavior, []), jm_initRange, [fld(this, f_weaponRange)])),
        set(fld(fld(this, f_fireTimeHelper), f_delay), conv(i, send(l_weaponProperties, jm_getReloadTime, [])))]).

    
jmethod('JcUnitLayer', i, jm_processBuiltTick, [l_allBinaryLayerManager],
    [nop,
        if(not(send(send(this, jm_getHealthInterface, []), jm_isAlive, [])), [
            if(send(this, jm_isReadyForExplosion, []), [
                local(l_currentFrame, send(fld(this, f_destroyAnimationInterface), jm_getFrame, [])),
                local(l_size, bin(i, sub, send(fld(this, f_destroyAnimationInterface), jm_getSize, []), 1)),
                if(eq(l_currentFrame, l_size), [
                    if(not(send(send(this, jm_getHealthInterface, []), jm_isAlive, [])), [
                        do(send(this, jm_setDestroyed, [true]))], [])], [
                    do(send(fld(this, f_destroyAnimationInterface), jm_nextFrame, []))])], [
                do(send(this, jm_setAnimationInterface, [fld(this, f_destroyAnimationInterface)])),
                do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcExplosionBasicSound', jm_getInstance, [])])),
                do(send(fld(this, f_shakeListener), jm_onSmallShakeEvent, [])),
                do(send(fld(this, f_vibration), jm_vibrate, [fld(this, f_duration), 0, 0])),
                do(send(this, jm_setReadyForExplosion, [true]))])], [
            do(sup(this, 'JcAdvancedRTSGameLayer', jm_processBuiltTick, [l_allBinaryLayerManager]))]),
        do(send(fld(this, f_captionAnimationHelper), jm_tick, [])),
        do(send(send(this, jm_getUnitWaypointBehavior, []), jm_processTick, [l_allBinaryLayerManager]))]).

    
jmethod('JcUnitLayer', i, jm_teleportTo, [l_geographicMapCellPosition],
    [nop,
        local(l_point, send(l_geographicMapCellPosition, jm_getMidPoint, [])),
        do(send(this, jm_setPosition, [bin(i, sub, send(l_point, jm_getX, []), send(this, jm_getHalfWidth, [])), bin(i, sub, send(l_point, jm_getY, []), send(this, jm_getHalfHeight, [])), fld(this, f_z)]))]).

    
jmethod('JcUnitLayer', i, jm_getCurrentGeographicMapCellPosition, [],
    [nop,
        local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_geographicMapCellPosition, send(l_geographicMapInterface, jm_getCellPositionAtXY, [bin(i, add, fld(this, f_x), send(this, jm_getHalfWidth, [])), bin(i, add, fld(this, f_y), send(this, jm_getHalfHeight, []))])),
        local(l_raceTrackGeographicMap, l_geographicMapInterface),
        if(not(send(l_raceTrackGeographicMap, jm_isValid, [l_geographicMapCellPosition])), [
            throw(new('JcException', [cat(str("Position is not really on the map: "), str(l_geographicMapCellPosition))]))], []),
        ret(l_geographicMapCellPosition)]).

    
jmethod('JcUnitLayer', i, jm_fire, [l_layerManager, l_gameKeyEvent],
    [nop,
        if(send(fld(this, f_fireTimeHelper), jm_isTimeTNT, []), [
            do(send(this, jm_fireAll, [l_layerManager]))], [
            do(send(this, jm_reload, []))])]).

    
jmethod('JcUnitLayer', i, jm_left, [],
    [nop,
        do(send(fld(this, f_initResourceAnimation), jm_previousRotation, [])),
        do(send(fld(this, f_decalAnimation), jm_previousRotation, [])),
        do(send(fld(this, f_rotationAnimationInterfaceP), jm_previousRotation, []))]).

    
jmethod('JcUnitLayer', i, jm_right, [],
    [nop,
        do(send(fld(this, f_initResourceAnimation), jm_nextRotation, [])),
        do(send(fld(this, f_decalAnimation), jm_nextRotation, [])),
        do(send(fld(this, f_rotationAnimationInterfaceP), jm_nextRotation, []))]).

    
jmethod('JcUnitLayer', i, jm_down, [],
    [nop,
        local(l_velocityProperties, send(send(this, jm_getVehicleProperties, []), jm_getVelocityProperties, [])),
        if(not(send(l_velocityProperties, jm_isOverXYMaxForwardVelocity, [])), [
            do(send(this, jm_accelerate, [fld(this, f_decelerationBasicDecimal)]))], [])]).

    
jmethod('JcUnitLayer', i, jm_up, [],
    [nop,
        local(l_velocityProperties, send(send(this, jm_getVehicleProperties, []), jm_getVelocityProperties, [])),
        if(not(send(l_velocityProperties, jm_isOverXYMaxForwardVelocity, [])), [
            do(send(this, jm_accelerate, [fld(this, f_accelerationBasicDecimal)]))], [])]).

    
jmethod('JcUnitLayer', i, jm_initInputProcessors, [],
    [nop,
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'RIGHT')), new('JcSpecialRightGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'LEFT')), new('JcSpecialLeftGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM0')), new('JcSpecialFireGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_POUND')), idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM0'))),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'DOWN')), new('JcSpecialDownGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'UP')), new('JcSpecialUpGameInputProcessor', [this])),
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_initInputProcessors, []))]).

    
jmethod('JcUnitLayer', i, jm_processInput, [l_layerManager],
    [nop,
        local(l_list, send(this, jm_getGameKeyEventList, [])),
        local(l_size, send(l_list, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_anyType, send(l_list, jm_get, [l_index])),
            local(l_key, scall('JcGameKeyEventUtil', jm_getKey, [l_anyType])),
            do(send(idx(fld(this, f_inputProcessorArray), l_key), jm_processEvent, [l_layerManager, sf('JcGameKeyEvent', 'NONE')]))]),
        do(send(l_list, jm_clear, [])),
        do(send(this, jm_groundFriction, [])),
        do(send(this, jm_move, []))]).

    
jmethod('JcUnitLayer', i, jm_accelerate, [l_accelerate],
    [nop,
        do(send(send(send(this, jm_getVehicleProperties, []), jm_getVelocityProperties, []), jm_addVelocityi, [send(l_accelerate, jm_getUnscaled, []), conv(i, send(send(fld(this, f_rotationAnimationInterfaceP), jm_getAngleInfoP, []), jm_getAngle, [])), 90]))]).

    
jmethod('JcUnitLayer', i, jm_fireAll, [l_layerManager],
    [nop,
        local(l_angleInfo, send(fld(this, f_rotationAnimationInterfaceP), jm_getAngleInfoP, [])),
        local(l_angle, conv(i, bin(i, add, send(l_angleInfo, jm_getAngle, []), fld(this, f_slightAngle)))),
        do(send(fld(this, f_hashtable), jm_put, [send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [1]), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [conv(i, send(send(scall('JcAngleFactory', jm_getInstance, []), jm_getAt, [l_angle]), jm_getValue, []))])])),
        local(l_salvoInterface, idx(send(this, jm_getPartInterfaceArray, []), 0)),
        do(send(l_salvoInterface, jm_process, [l_layerManager, conv(s, l_angle), conv(s, 90)]))]).

    
jmethod('JcUnitLayer', i, jm_downgrade, [],
    [nop,
        if(cmp(gt, send(this, jm_getLevel, []), 1), [
            do(sup(this, 'JcAdvancedRTSGameLayer', jm_downgrade, []))], [])]).

    
jmethod('JcUnitLayer', i, jm_upgrade, [],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_upgrade, [])),
        do(send(this, jm_initRangeHack, []))]).

    
jmethod('JcUnitLayer', i, jm_groundFriction, [],
    [nop,
        local(l_vehicleFrictionProperties, send(send(this, jm_getVehicleProperties, []), jm_getVehicleFrictionProperties, [])),
        do(send(send(send(this, jm_getVehicleProperties, []), jm_getVehicleFrictionProperties, []), jm_friction, [send(send(this, jm_getVehicleProperties, []), jm_getVelocityProperties, []), send(l_vehicleFrictionProperties, jm_getTireFrictionNominator, [])]))]).

    
jmethod('JcUnitLayer', i, jm_trackTo, [l_reason],
    [nop,
        local(l_waypointBehaviorBase, fld(this, f_waypointBehaviorBase)),
        local(l_nextUnvisitedPathGeographicMapCellPosition, send(l_waypointBehaviorBase, jm_getNextUnvisitedPathGeographicMapCellPosition, [])),
        local(l_point, send(l_nextUnvisitedPathGeographicMapCellPosition, jm_getMidPoint, [])),
        local(l_dx, bin(i, sub, bin(i, add, send(this, jm_getXP, []), send(this, jm_getHalfWidth, [])), send(l_point, jm_getX, []))),
        local(l_dy, bin(i, sub, bin(i, add, send(this, jm_getYP, []), send(this, jm_getHalfHeight, [])), send(l_point, jm_getY, []))),
        do(send(fld(this, f_rtsLogHelper), jm_trackTo, [this, l_nextUnvisitedPathGeographicMapCellPosition, l_dx, l_dy, l_reason])),
        do(send(this, jm_trackToDXY, [l_dx, l_dy]))]).

    
jmethod('JcUnitLayer', i, jm_trackToDXY, [l_dx, l_dy],
    [nop,
        local(l_angleOfTarget, 0),
        do(send(this, jm_trackToDXYTargetAngle, [l_dx, l_dy, l_angleOfTarget]))]).

    
jmethod('JcUnitLayer', i, jm_turnTo, [l_dx, l_dy, l_targetAngle],
    [nop,
        local(l_waypointBehaviorBase, fld(this, f_waypointBehaviorBase)),
        local(l_nextUnvisitedPathGeographicMapCellPosition, send(l_waypointBehaviorBase, jm_getNextUnvisitedPathGeographicMapCellPosition, [])),
        local(l_evading, false),
        if(eq(send(send(this, jm_getUnitWaypointBehavior, []), jm_getSensorAction, []), fld(scall('JcSensorActionFactory', jm_getInstance, []), f_EVADE)), [
            do(send(fld(this, f_rtsLogHelper), jm_evade, [this])),
            set(l_evading, true),
            set(l_targetAngle, bin(i, add, l_targetAngle, 180))], []),
        local(l_angleInfo, send(fld(this, f_rotationAnimationInterfaceP), jm_getAngleInfoP, [])),
        local(l_angle, send(scall('JcFrameUtil', jm_getInstance, []), jm_adjustAngleToFrameAngle, [bin(i, sub, conv(i, send(l_angleInfo, jm_getAngle, [])), 270)])),
        do(send(fld(this, f_rtsLogHelper), jm_turnTo, [this, l_dx, l_dy, l_angleInfo, l_angle, fld(this, f_movementAngle), l_evading, l_targetAngle])),
        local(l_gameKeyEventFactory, scall('JcGameKeyEventFactory', jm_getInstance, [])),
        if(and(eq(l_dx, 0), eq(l_dy, 0)), [
            do(send(fld(this, f_rtsLogHelper), jm_doneMoving, [this])),
            ret(true)], [
            if(eq(conv(i, send(fld(this, f_movementAngle), jm_getValue, [])), l_angle), [
            if(and(cmp(gt, l_dx, 0), eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_LEFT))), [
                do(send(fld(this, f_rtsLogHelper), jm_movingLeft, [this])),
                ret(false)], []),
            if(and(cmp(lt, l_dx, 0), eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_RIGHT))), [
                do(send(fld(this, f_rtsLogHelper), jm_movingRight, [this])),
                ret(false)], []),
            if(and(cmp(gt, l_dy, 0), eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_UP))), [
                do(send(fld(this, f_rtsLogHelper), jm_movingUp, [this])),
                ret(false)], []),
            if(and(cmp(lt, l_dy, 0), eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_DOWN))), [
                do(send(fld(this, f_rtsLogHelper), jm_movingDown, [this])),
                ret(false)], []),
            do(send(fld(this, f_rtsLogHelper), jm_currentMoveEnded, [this])),
            if(or(eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_LEFT)), eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_RIGHT))), [
                do(send(this, jm_handleDeltalY, [l_dx, l_dy]))], [
                if(or(eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_UP)), eq(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_DOWN))), [
                do(send(this, jm_handleDeltalX, [l_dx, l_dy]))], [])]),
            ret(true)], [
            if(ne(l_nextUnvisitedPathGeographicMapCellPosition, sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')), [
                if(ne(fld(this, f_steeringInsideGeographicMapCellPosition), l_nextUnvisitedPathGeographicMapCellPosition), [
                    if(and(cmp(gt, rt(math_abs, [l_dx]), rt(math_abs, [l_dy])), ne(l_dy, 0)), [
                        do(send(this, jm_handleDeltalY, [l_dx, l_dy]))], [
                        if(ne(l_dx, 0), [
                        do(send(this, jm_handleDeltalX, [l_dx, l_dy]))], [
                        do(send(this, jm_handleDeltalY, [l_dx, l_dy]))])])], []),
                local(l_deltaAngle2, bin(i, sub, send(fld(this, f_movementAngle), jm_getValue, []), l_angle)),
                if(cmp(gt, l_deltaAngle2, 0), [
                    do(send(fld(this, f_rtsLogHelper), jm_rotateRight, [this])),
                    do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'RIGHT')])]))], [
                    do(send(fld(this, f_rtsLogHelper), jm_rotateLeft, [this])),
                    do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'LEFT')])]))]),
                ret(true)], [
                do(send(fld(this, f_rtsLogHelper), jm_noRotation, [this]))]),
            ret(false)])])]).

    
jmethod('JcUnitLayer', i, jm_handleDeltalX, [l_dx, l_dy],
    [nop,
        local(l_waypointBehaviorBase, fld(this, f_waypointBehaviorBase)),
        local(l_nextUnvisitedPathGeographicMapCellPosition, send(l_waypointBehaviorBase, jm_getNextUnvisitedPathGeographicMapCellPosition, [])),
        if(cmp(gt, l_dx, 0), [
            set(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_LEFT)),
            set(fld(this, f_steeringInsideGeographicMapCellPosition), l_nextUnvisitedPathGeographicMapCellPosition)], [
            set(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_RIGHT)),
            set(fld(this, f_steeringInsideGeographicMapCellPosition), l_nextUnvisitedPathGeographicMapCellPosition)]),
        do(send(fld(this, f_rtsLogHelper), jm_handle, [this, fld(this, f_movementAngle)]))]).

    
jmethod('JcUnitLayer', i, jm_handleDeltalY, [l_dx, l_dy],
    [nop,
        local(l_waypointBehaviorBase, fld(this, f_waypointBehaviorBase)),
        local(l_nextUnvisitedPathGeographicMapCellPosition, send(l_waypointBehaviorBase, jm_getNextUnvisitedPathGeographicMapCellPosition, [])),
        if(cmp(gt, l_dy, 0), [
            set(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_UP)),
            set(fld(this, f_steeringInsideGeographicMapCellPosition), l_nextUnvisitedPathGeographicMapCellPosition)], [
            set(fld(this, f_movementAngle), fld(fld(this, f_angleFactory), f_DOWN)),
            set(fld(this, f_steeringInsideGeographicMapCellPosition), l_nextUnvisitedPathGeographicMapCellPosition)]),
        do(send(fld(this, f_rtsLogHelper), jm_handle, [this, fld(this, f_movementAngle)]))]).

    
jmethod('JcUnitLayer', i, jm_trackToDXYTargetAngle, [l_dx, l_dy, l_targetAngle],
    [nop,
        local(l_list, send(send(this, jm_getUnitWaypointBehavior, []), jm_getSteeringVisitorList, [])),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                local(l_steeringVisitor, send(l_list, jm_get, [l_index])),
                local(l_anyType, send(l_steeringVisitor, jm_visit, [this])),
                if(eq(l_anyType, null), [
                    do(send(l_list, jm_removeAt, [l_index]))], [])]),
            do(send(this, jm_fireOrMove, []))], [
            if(not(send(this, jm_turnTo, [l_dx, l_dy, l_targetAngle])), [
            do(send(this, jm_fireOrMove, []))], [])])]).

    
jmethod('JcUnitLayer', i, jm_fireOrMove, [],
    [nop,
        local(l_gameKeyEventFactory, scall('JcGameKeyEventFactory', jm_getInstance, [])),
        if(send(send(this, jm_getUnitWaypointBehavior, []), jm_needToMove, []), [
            do(send(fld(this, f_rtsLayer2LogHelper), jm_steeringUp, [this])),
            if(and(fld(this, f_showMoreCaptionStates), not(send(fld(this, f_captionAnimationHelper), jm_isShowing, []))), [
                do(send(fld(this, f_captionAnimationHelper), jm_update, [sf('JcUnitLayer', 'MOVE'), fld(fld(this, f_basicColorFactory), f_GREEN)]))], []),
            do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'UP')])]))], [
            do(send(fld(this, f_captionAnimationHelper), jm_update, [fld(scall('JcCommonPhoneStrings', jm_getInstance, []), f_FIRE), fld(fld(this, f_basicColorFactory), f_RED)])),
            do(send(fld(this, f_rtsLayer2LogHelper), jm_steeringFireOrStop, [this])),
            do(send(this, jm_allStop, [])),
            do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'KEY_NUM0')])])),
            do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_fireEvent, [send(this, jm_getTrackingEvent, [])]))])]).

    
jmethod('JcUnitLayer', i, jm_move, [],
    [nop,
        try([
            local(l_velocityProperties, send(send(this, jm_getVehicleProperties, []), jm_getVelocityProperties, [])),
            local(l_velocityXScaled, conv(l, send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_getScaled, []))),
            local(l_velocityYScaled, conv(l, send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_getScaled, []))),
            do(send(send(this, jm_getUnitWaypointBehavior, []), jm_move, [])),
            if(or(ne(l_velocityXScaled, 0), ne(l_velocityYScaled, 0)), [
                do(send(send(this, jm_getUnitWaypointBehavior, []), jm_setMoving, [true])),
                local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
                local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
                do(send(fld(this, f_layerPartialCellPositionsUtil), jm_getAllDXY, [l_geographicMapInterface, this, conv(i, l_velocityXScaled), conv(i, l_velocityYScaled), scall('JcUnitLayer', jm_getPartialpositionlist, [])])),
                local(l_cellPosition, send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_getCellPositionWithDrop, [scall('JcUnitLayer', jm_getPartialpositionlist, [])])),
                if(eq(l_cellPosition, fld(fld(this, f_cellPositionFactory), f_NONE)), [
                    local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
                    local(l_tiledLayerUtil, scall('JcTiledLayerUtil', jm_getInstance, [])),
                    local(l_x, bin(i, add, fld(this, f_x), conv(i, l_velocityXScaled))),
                    local(l_y, bin(i, add, fld(this, f_y), conv(i, l_velocityYScaled))),
                    set(l_x, send(l_tiledLayerUtil, jm_keepOnMapX, [l_tiledLayer, l_x, send(this, jm_getWidth, [])])),
                    set(l_y, send(l_tiledLayerUtil, jm_keepOnMapY, [l_tiledLayer, l_y, send(this, jm_getHeight, [])])),
                    do(send(this, jm_setPosition, [l_x, l_y, fld(this, f_z)]))], [
                    local(l_allbinaryLayer, send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_getLayerInterface, [l_cellPosition])),
                    do(send(send(this, jm_getUnitWaypointBehavior, []), jm_setMovingFromStopped, [false])),
                    do(send(send(this, jm_getUnitWaypointBehavior, []), jm_addBuildingChase, [l_allbinaryLayer, l_cellPosition]))])], []),
            if(send(send(this, jm_getUnitWaypointBehavior, []), jm_isMoving, []), [
                do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_fireEvent, [send(this, jm_getTrackingEvent, [])]))], [
                do(send(send(this, jm_getUnitWaypointBehavior, []), jm_setMovingFromStopped, [false]))]),
            if(and(send(send(this, jm_getUnitWaypointBehavior, []), jm_isMovingFromStopped, []), send(this, jm_isVisible, [])), [
                do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [fld(this, f_moveSoundInterface)]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "move", l_e]))])], none)]).

    
jmethod('JcUnitLayer', i, jm_allStop, [],
    [nop,
        local(l_velocityProperties, send(send(this, jm_getVehicleProperties, []), jm_getVelocityProperties, [])),
        do(send(send(l_velocityProperties, jm_getVelocityXBasicDecimalP, []), jm_setint, [0])),
        do(send(send(l_velocityProperties, jm_getVelocityYBasicDecimalP, []), jm_setint, [0]))]).

    
jmethod('JcUnitLayer', i, jm_paint, [l_graphics],
    [nop,
        if(send(this, jm_isVisible, []), [
            do(sup(this, 'JcAdvancedRTSGameLayer', jm_paint, [l_graphics])),
            local(l_viewPosition, send(this, jm_getViewPosition, [])),
            local(l_viewX, send(l_viewPosition, jm_getX, [])),
            local(l_viewY, send(l_viewPosition, jm_getY, [])),
            do(send(fld(this, f_decalAnimation), jm_paintXY, [l_graphics, l_viewX, l_viewY])),
            do(send(fld(this, f_rangeAnimation), jm_paintXY, [l_graphics, l_viewX, l_viewY])),
            do(send(fld(this, f_sensorRangeAnimation), jm_paintXY, [l_graphics, l_viewX, l_viewY])),
            do(send(fld(this, f_damageFloatersPaintableInterface), jm_paint, [l_graphics])),
            do(send(fld(this, f_healthBar), jm_paint, [l_graphics])),
            do(send(fld(this, f_captionAnimationHelper), jm_paintXY, [l_graphics, l_viewX, l_viewY])),
            do(send(fld(this, f_pathAnimation), jm_paintXY, [l_graphics, l_viewX, l_viewY])),
            do(send(fld(this, f_resourceAnimation), jm_paintXY, [l_graphics, l_viewX, l_viewY]))], [])]).

    
jmethod('JcUnitLayer', i, jm_onBuildingEvent, [l_event],
    [nop,
        local(l_buildingLayer, send(l_event, jm_getRtsLayer, [])),
        do(send(send(this, jm_getUnitWaypointBehavior, []), jm_moveAwayFromBuilding, [l_buildingLayer]))]).

    
jmethod('JcUnitLayer', i, jm_getVehicleProperties, [],
    [nop,
        ret(fld(this, f_vehicleProperties))]).

    
jmethod('JcUnitLayer', i, jm_damage, [l_damage, l_damageType],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_damage, [l_damage, l_damageType])),
        do(send(fld(this, f_damageFloaters), jm_add, [l_damage])),
        if(cmp(gt, l_damage, 0), [
            do(send(send(this, jm_getHealthInterface, []), jm_damage, [l_damage]))], [])]).

    
jmethod('JcUnitLayer', i, jm_getDamage, [l_damageType],
    [nop,
        ret(0)]).

    
jmethod('JcUnitLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "setDestroyed"])),
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_setDestroyed, [l_destroyed])),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcWaypointEventHandlerFactory', jm_getInstance, [idx(send(this, jm_getGroupInterface, []), 0)]), jm_removeListener, [send(this, jm_getUnitWaypointBehavior, [])])),
            do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_removeListener, [this])),
            do(send(scall('JcBuildingEventHandler', jm_getInstance, []), jm_removeListener, [this])),
            if(not(send(send(this, jm_getHealthInterface, []), jm_isAlive, [])), [
                local(l_damage, send(send(this, jm_getHealthInterface, []), jm_getMaxHealth, [])),
                if(cmp(gt, l_damage, 10), [
                    do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcExplosionBasicSound', jm_getInstance, [])])),
                    if(cmp(lt, l_damage, 100), [
                        do(send(fld(this, f_shakeListener), jm_onSmallShakeEvent, [])),
                        do(send(fld(this, f_vibration), jm_vibrate, [fld(this, f_duration), 0, 0]))], [
                        if(cmp(lt, l_damage, 1000), [
                        do(send(fld(this, f_shakeListener), jm_onMediumShakeEvent, [])),
                        do(send(fld(this, f_vibration), jm_vibrate, [bin(i, mul, fld(this, f_duration), 2), 0, 0]))], [
                        if(cmp(lt, l_damage, 3000), [
                        do(send(fld(this, f_shakeListener), jm_onLargeShakeEvent, [])),
                        do(send(fld(this, f_vibration), jm_vibrate, [bin(i, mul, fld(this, f_duration), 4), 0, 0]))], [])])])], [])], [])], [])]).

    
jmethod('JcUnitLayer', i, jm_getLoad, [],
    [nop,
        ret(fld(this, f_resourceLoad))]).

    
jmethod('JcUnitLayer', i, jm_clearResourceAnimation, [],
    [nop,
        set(fld(this, f_resourceAnimation), send(scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0]))]).

    
jmethod('JcUnitLayer', i, jm_setLoad, [l_resource],
    [nop,
        if(cmp(gt, l_resource, 0), [
            set(fld(this, f_resourceAnimation), fld(this, f_initResourceAnimation))], [
            do(send(this, jm_clearResourceAnimation, []))]),
        set(fld(this, f_resourceLoad), l_resource)]).

    
jmethod('JcUnitLayer', i, jm_addLoad, [l_resource],
    [nop,
        set(fld(this, f_resourceLoad), bin(i, add, fld(this, f_resourceLoad), l_resource))]).

    
jmethod('JcUnitLayer', i, jm_handleCost, [l_ownerLayer],
    [nop,
        if(cmp(gt, send(this, jm_getLoad, []), 0), [
            do(send(fld(this, f_CAPITAL_EVENT), jm_setValue, [send(this, jm_getLoad, [])])),
            do(send(scall('JcCapitalEventHandlerFactory', jm_getInstance, [idx(send(l_ownerLayer, jm_getGroupInterface, []), 0)]), jm_fireEvent, [fld(this, f_CAPITAL_EVENT)])),
            do(send(this, jm_setLoad, [0]))], [])]).

    
jmethod('JcUnitLayer', i, jm_createHudPaintable, [],
    [nop,
        local(l_rtsLayerHudPaintable, scall('JcRTSLayerHudPaintable', jm_getInstance, [])),
        do(send(l_rtsLayerHudPaintable, jm_setBasicColorP, [send(fld(this, f_allBinaryGameLayerManagerP), jm_getForegroundBasicColor, [])])),
        do(send(l_rtsLayerHudPaintable, jm_setRtsLayer, [this])),
        ret(l_rtsLayerHudPaintable)]).

    
jmethod('JcUnitLayer', i, jm_getHudPaintable, [],
    [nop,
        local(l_rtsLayerHudPaintable, scall('JcRTSLayerHudPaintable', jm_getInstance, [])),
        ret(l_rtsLayerHudPaintable)]).

    
jmethod('JcUnitLayer', i, jm_getType, [],
    [nop,
        ret(1)]).

    
jmethod('JcUnitLayer', s, jm_getStaticType, [],
    [nop,
        ret(1)]).

    
jmethod('JcUnitLayer', i, jm_getUnitWaypointBehavior, [],
    [nop,
        ret(send(this, jm_getWaypointBehavior, []))]).

    
jmethod('JcUnitLayer', i, jm_getTrackingEvent, [],
    [nop,
        ret(fld(this, f_trackingEvent))]).

    
jmethod('JcUnitLayer', i, jm_getCaptionAnimationHelper, [],
    [nop,
        ret(fld(this, f_captionAnimationHelper))]).

    
jmethod('JcUnitLayer', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(false)]).

    
jmethod('JcUnitLayer', i, jm_getMaxResourceLoad, [],
    [nop,
        ret(fld(this, f_maxResourceLoad))]).

    
jmethod('JcUnitLayer', s, jm_getPartialpositionlist, [],
    [nop,
        ret(sf('JcUnitLayer', 'partialPositionList'))]).

