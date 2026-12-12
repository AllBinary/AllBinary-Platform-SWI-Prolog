% Generated Code Do Not Modify

jclass('JcRTSLayer', 'JcMultiPlayerGameLayer', ['JcTickableInterface', 'JcGameInputInterface', 'JcGameKeyEventSourceInterface', 'JcRTSInterface', 'JcPathFindingLayerInterface'], [f_debug = false, f_showMoreCaptionStates = false, f_inputProcessorArray = null, f_rtsLayer2LogHelper = null, f_waypointLogHelperP = null, f_waypoint2LogHelperP = null, f_waypointRunnableLogHelperP = null, f_rtsFormInput = null, f_verticleBuildAnimationInterface = null, f_rangeAnimation = null, f_initRangeAnimation = null, f_sensorRangeAnimation = null, f_initSensorRangeAnimation = null, f_baseAnimationInterface = null, f_buildFrameTimeHelper = null, f_buildAnimationInterface = null, f_animationInterface = null, f_initAnimationInterface = null, f_indexedButShouldBeRotationAnimationInterface = null, f_emptyAnimationInterface = null, f_destroyAnimationInterface = null, f_fireTimeHelper = null, f_rootName = null, f_hashtable = null, f_BUILD_VALUE = 0, f_geographicMapCellPositionAreaBase = null, f_healthInterface = null, f_level = 0, f_maxLevel = 0, f_hackVerticleBuild = 0, f_slightAngle = 0, f_percentCompleteP = 0, f_destroyed = false, f_selected = false, f_rtsLayerUtil = null, f_layerDistanceUtil = null], ['id' = 0, 'MAIN_INDEX' = 0, 'SECONDARY_INDEX' = 0], 'org.allbinary.game.layer', class).

jmethod('JcRTSLayer', s, jclinit, [],
    [nop,
        do(scall('JcMultiPlayerGameLayer', jclinit, [])),
        set(sf('JcRTSLayer', 'id'), 0),
        set(sf('JcRTSLayer', 'MAIN_INDEX'), 0),
        set(sf('JcRTSLayer', 'SECONDARY_INDEX'), 1)]).

    
jmethod('JcRTSLayer', s, jm_createSimulatedInstance, [l_remoteInfo],
    [nop,
        local(l_nullAnimationInterfaceFactoryInterface, scall('JcNullAnimationFactory', jm_getFactoryInstance, [])),
        local(l_nullIndexedAnimationInterfaceFactoryInterface, scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, [])),
        ret(new('JcRTSLayer', [sf('JcRemoteInfo', 'REMOTE_INFO'), fld(scall('JcGroupFactory', jm_getInstance, []), f_NULL_GROUP_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcHealth', 'NULL_HEALTH'), scall('JcNullRTSFormInputFactory', jm_getInstance, []), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, []), sf('JcRectangleFactory', 'SINGLETON'), 0, 0, new('JcTileLayerPositionIntoViewPosition', [])]))]).

    
jmethod('JcRTSLayer', s, jnew, [l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition],
    [ret(alloc('JcRTSLayer', jinit_JcRTSLayer, [l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition], false))]).

jmethod('JcRTSLayer', i, jinit_JcRTSLayer, [l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition],
    [nop,
        do(nv(this, 'JcMultiPlayerGameLayer', jinit_JcMultiPlayerGameLayer, [l_remoteInfo, l_groupInterface, l_name, l_rectangle, l_viewPosition])),
        set(fld(this, f_debug), true),
        set(fld(this, f_showMoreCaptionStates), fld(this, f_debug)),
        set(fld(this, f_inputProcessorArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_rtsLayer2LogHelper), scall('JcRTSLayer2LogHelper', jm_getInstance, [])),
        set(fld(this, f_waypointLogHelperP), scall('JcWaypointLogHelper', jm_getInstance, [])),
        set(fld(this, f_waypoint2LogHelperP), scall('JcWaypoint2LogHelper', jm_getInstance, [])),
        set(fld(this, f_waypointRunnableLogHelperP), scall('JcWaypointRunnableLogHelper', jm_getInstance, [])),
        set(fld(this, f_buildFrameTimeHelper), new('JcTimeDelayHelper', [50])),
        set(fld(this, f_fireTimeHelper), new('JcTimeDelayHelper', [700])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(fld(this, f_BUILD_VALUE), 63),
        set(fld(this, f_healthInterface), sf('JcHealth', 'NULL_HEALTH')),
        set(fld(this, f_level), 1),
        set(fld(this, f_maxLevel), 1),
        set(fld(this, f_hackVerticleBuild), fld(this, f_BUILD_VALUE)),
        set(fld(this, f_slightAngle), 0),
        set(fld(this, f_destroyed), false),
        set(fld(this, f_selected), false),
        set(fld(this, f_rtsLayerUtil), scall('JcRTSLayerUtil', jm_getInstance, [])),
        set(fld(this, f_layerDistanceUtil), scall('JcLayerDistanceUtil', jm_getInstance, [])),
        do(send(this, jm_initInputProcessors, [])),
        set(fld(this, f_rootName), l_rootName),
        set(fld(this, f_healthInterface), l_healthInterface),
        set(fld(this, f_rtsFormInput), l_rtsFormInput),
        do(send(this, jm_setPosition, [l_x, l_y, fld(this, f_z)])),
        set(fld(this, f_verticleBuildAnimationInterface), send(l_verticleBuildAnimationInterfaceFactoryInterface, jm_getInstance, [0])),
        set(fld(this, f_buildAnimationInterface), send(l_buildAnimationInterfaceFactoryInterface, jm_getInstance, [0])),
        set(fld(this, f_baseAnimationInterface), send(l_baseAnimationInterfaceFactoryInterface, jm_getInstance, [0])),
        set(fld(this, f_emptyAnimationInterface), send(l_emptyAnimationInterfaceFactoryInterface, jm_getInstance, [0])),
        set(fld(this, f_indexedButShouldBeRotationAnimationInterface), send(l_animationInterfaceFactoryInterface, jm_getInstance, [0])),
        set(fld(this, f_initAnimationInterface), fld(this, f_indexedButShouldBeRotationAnimationInterface)),
        set(fld(this, f_destroyAnimationInterface), send(l_proceduralAnimationInterfaceFactoryInterface, jm_getInstanceAnimation, [fld(this, f_indexedButShouldBeRotationAnimationInterface)])),
        local(l_animation, send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_rangeAnimation), l_animation),
        set(fld(this, f_initRangeAnimation), l_animation),
        set(fld(this, f_sensorRangeAnimation), l_animation),
        set(fld(this, f_initSensorRangeAnimation), l_animation),
        set(fld(this, f_animationInterface), fld(this, f_initAnimationInterface)),
        set(fld(this, f_geographicMapCellPositionAreaBase), new('JcGeographicMapCellPositionArea', [this]))]).

    
jmethod('JcRTSLayer', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        do(sup(this, 'JcMultiPlayerGameLayer', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_tiledLayer, send(l_geographicMapInterface, jm_getAllBinaryTiledLayer, [])),
        local(l_viewPosition2, send(this, jm_getViewPosition, [])),
        do(send(l_viewPosition2, jm_setTiledLayer, [l_tiledLayer])),
        do(send(this, jm_updateWaypointBehavior, [l_geographicMapInterface]))]).

    
jmethod('JcRTSLayer', i, jm_updateWaypointBehavior, [l_geographicMapInterface],
    [nop,
        do(send(fld(this, f_geographicMapCellPositionAreaBase), jm_update, [l_geographicMapInterface]))]).

    
jmethod('JcRTSLayer', i, jm_construct, [l_rtsPlayerLayerInterface],
    [nop,
        do(send(scall('JcViewPositionEventHandler', jm_getInstance, []), jm_addListener, [this])),
        set(fld(this, f_animationInterface), fld(this, f_buildAnimationInterface)),
        set(fld(this, f_hackVerticleBuild), 0)]).

    
jmethod('JcRTSLayer', i, jm_select, [],
    [nop,
        set(fld(this, f_rangeAnimation), fld(this, f_initRangeAnimation)),
        set(fld(this, f_sensorRangeAnimation), fld(this, f_initSensorRangeAnimation)),
        do(send(this, jm_setSelected, [true]))]).

    
jmethod('JcRTSLayer', i, jm_deselect, [],
    [nop,
        local(l_animation, send(scall('JcNullAnimationFactory', jm_getFactoryInstance, []), jm_getInstance, [0])),
        set(fld(this, f_rangeAnimation), l_animation),
        set(fld(this, f_sensorRangeAnimation), l_animation),
        do(send(this, jm_setSelected, [false]))]).

    
jmethod('JcRTSLayer', i, jm_setSelected, [l_selected],
    [nop,
        set(fld(this, f_selected), l_selected)]).

    
jmethod('JcRTSLayer', i, jm_isSelected, [],
    [nop,
        ret(fld(this, f_selected))]).

    
jmethod('JcRTSLayer', i, jm_getPercentComplete, [],
    [nop,
        ret(fld(this, f_percentCompleteP))]).

    
jmethod('JcRTSLayer', i, jm_getScrollSelectionForm, [],
    [nop,
        ret(scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, []))]).

    
jmethod('JcRTSLayer', i, jm_initInputProcessors, [],
    [nop,
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_inputProcessorArray)]))]).

    
jmethod('JcRTSLayer', i, jm_processBuiltTick, [l_allBinaryLayerManager],
    [nop,
        set(fld(this, f_animationInterface), fld(this, f_indexedButShouldBeRotationAnimationInterface))]).

    
jmethod('JcRTSLayer', i, jm_processTick, [l_allBinaryLayerManager],
    [nop,
        try([
            if(send(this, jm_isCompleted, []), [
                do(send(this, jm_processBuiltTick, [l_allBinaryLayerManager]))], [
                do(send(this, jm_build, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "processTick", l_e]))])], none)]).

    
jmethod('JcRTSLayer', i, jm_processInput, [l_layerManager],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_reload, [],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_onMovement, [l_trackingEvent],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_onMovementFound, [l_trackingEvent],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcMultiPlayerGameLayer', jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcMultiPlayerGameLayer', jm_paintFirst, [l_graphics])),
        local(l_viewPosition, send(this, jm_getViewPosition, [])),
        local(l_viewX, send(l_viewPosition, jm_getX, [])),
        local(l_viewY, send(l_viewPosition, jm_getY, [])),
        do(send(send(this, jm_getAnimationInterface, []), jm_paintXY, [l_graphics, l_viewX, l_viewY]))]).

    
jmethod('JcRTSLayer', i, jm_damage, [l_damage, l_damageType],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_getSourceId, [],
    [nop,
        ret(sf('JcRTSLayer', 'id'))]).

    
jmethod('JcRTSLayer', i, jm_downgrade, [],
    [nop,
        do(send(fld(this, f_rtsLayerUtil), jm_downgrade, [this]))]).

    
jmethod('JcRTSLayer', i, jm_upgrade, [],
    [nop,
        do(send(fld(this, f_rtsLayerUtil), jm_upgrade, [this]))]).

    
jmethod('JcRTSLayer', i, jm_isCompleted, [],
    [nop,
        if(cmp(lt, fld(this, f_hackVerticleBuild), fld(this, f_BUILD_VALUE)), [
            ret(false)], [
            ret(true)])]).

    
jmethod('JcRTSLayer', i, jm_build, [],
    [nop,
        if(send(fld(this, f_buildFrameTimeHelper), jm_isTimeTNT, []), [
            set(fld(this, f_animationInterface), fld(this, f_buildAnimationInterface)),
            do(send(fld(this, f_verticleBuildAnimationInterface), jm_nextFrame, [])),
            do(pre(fld(this, f_hackVerticleBuild), i, 1))], []),
        set(fld(this, f_percentCompleteP), bin(i, div, bin(i, mul, 100, fld(this, f_hackVerticleBuild)), fld(this, f_BUILD_VALUE))),
        do(send(send(this, jm_getHudPaintable, []), jm_updateInfo, []))]).

    
jmethod('JcRTSLayer', i, jm_isSelfUpgradeable, [],
    [nop,
        ret(true)]).

    
jmethod('JcRTSLayer', i, jm_getCost, [],
    [nop,
        ret(send(fld(this, f_rtsLayerUtil), jm_getCost, [this]))]).

    
jmethod('JcRTSLayer', i, jm_getDowngradeCost, [],
    [nop,
        ret(send(fld(this, f_rtsLayerUtil), jm_getDowngradeCost, [this]))]).

    
jmethod('JcRTSLayer', i, jm_getUpgradeCost, [],
    [nop,
        ret(send(fld(this, f_rtsLayerUtil), jm_getUpgradeCost, [this]))]).

    
jmethod('JcRTSLayer', i, jm_isUpgradeable, [],
    [nop,
        if(cmp(lt, send(this, jm_getLevel, []), send(this, jm_getMaxLevel, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcRTSLayer', i, jm_isDowngradeable, [],
    [nop,
        if(cmp(gt, send(this, jm_getLevel, []), 1), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcRTSLayer', i, jm_getLevel, [],
    [nop,
        ret(fld(this, f_level))]).

    
jmethod('JcRTSLayer', i, jm_setLevel, [l_level],
    [nop,
        set(fld(this, f_level), l_level)]).

    
jmethod('JcRTSLayer', i, jm_getVerticleBuildAnimationInterface, [],
    [nop,
        ret(fld(this, f_verticleBuildAnimationInterface))]).

    
jmethod('JcRTSLayer', i, jm_getAnimationInterface, [],
    [nop,
        ret(fld(this, f_animationInterface))]).

    
jmethod('JcRTSLayer', i, jm_setAnimationInterface, [l_animationInterface],
    [nop,
        set(fld(this, f_animationInterface), l_animationInterface)]).

    
jmethod('JcRTSLayer', i, jm_setTarget, [l_targetGameLayer],
    [nop,
        local(l_anotherTargetDistance, send(fld(this, f_layerDistanceUtil), jm_getDistance, [this, l_targetGameLayer])),
        local(l_waypointBehaviorBase, send(this, jm_getWaypointBehavior, [])),
        do(send(l_waypointBehaviorBase, jm_setTargetWithDistance, [l_targetGameLayer, l_anotherTargetDistance]))]).

    
jmethod('JcRTSLayer', i, jm_createHudPaintable, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_getHudPaintable, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_getMaxLevel, [],
    [nop,
        ret(fld(this, f_maxLevel))]).

    
jmethod('JcRTSLayer', i, jm_setMaxLevel, [l_maxLevel],
    [nop,
        set(fld(this, f_maxLevel), l_maxLevel)]).

    
jmethod('JcRTSLayer', i, jm_getHealthInterface, [],
    [nop,
        ret(fld(this, f_healthInterface))]).

    
jmethod('JcRTSLayer', i, jm_setHealthInterface, [l_healthInterface],
    [nop,
        set(fld(this, f_healthInterface), l_healthInterface)]).

    
jmethod('JcRTSLayer', i, jm_getRTSFormInput, [],
    [nop,
        ret(fld(this, f_rtsFormInput))]).

    
jmethod('JcRTSLayer', i, jm_isDestroyed, [],
    [nop,
        ret(fld(this, f_destroyed))]).

    
jmethod('JcRTSLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        set(fld(this, f_destroyed), l_destroyed),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcDestroyedLayerProcessor', jm_getInstance, []), jm_add, [this])),
            do(send(scall('JcViewPositionEventHandler', jm_getInstance, []), jm_removeListener, [this]))], [])]).

    
jmethod('JcRTSLayer', i, jm_getEndGeographicMapCellPositionList, [],
    [nop,
        ret(send(fld(this, f_geographicMapCellPositionAreaBase), jm_getOccupyingGeographicMapCellPositionList, []))]).

    
jmethod('JcRTSLayer', i, jm_getGeographicMapCellPositionArea, [],
    [nop,
        ret(fld(this, f_geographicMapCellPositionAreaBase))]).

    
jmethod('JcRTSLayer', i, jm_shouldHandleStartSameAsEnd, [],
    [nop,
        ret(true)]).

    
jmethod('JcRTSLayer', i, jm_handleCost, [l_ownerLayer],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_getWaypointBehavior, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_getParentLayer, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_getRTSLayer2LogHelper, [],
    [nop,
        ret(fld(this, f_rtsLayer2LogHelper))]).

    
jmethod('JcRTSLayer', i, jm_getWaypointLogHelper, [],
    [nop,
        ret(fld(this, f_waypointLogHelperP))]).

    
jmethod('JcRTSLayer', i, jm_getWaypoint2LogHelper, [],
    [nop,
        ret(fld(this, f_waypoint2LogHelperP))]).

    
jmethod('JcRTSLayer', i, jm_getWaypointRunnableLogHelper, [],
    [nop,
        ret(fld(this, f_waypointRunnableLogHelperP))]).

    
jmethod('JcRTSLayer', i, jm_shouldAddWaypointFromBuilding, [],
    [nop,
        ret(false)]).

    
jmethod('JcRTSLayer', i, jm_getCaptionAnimationHelper, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_isShowMoreCaptionStates, [],
    [nop,
        ret(fld(this, f_showMoreCaptionStates))]).

    
jmethod('JcRTSLayer', i, jm_init, [l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_getCurrentGeographicMapCellPosition, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_getTopLeftGeographicMapCellPosition, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_getMoveOutOfBuildAreaPath, [l_geographicMapCellPosition],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_setClosestGeographicMapCellHistory, [l_pathsList],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_teleportTo, [l_geographicMapCellPosition],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_setLoad, [l_resource],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_getSurroundingGeographicMapCellPositionList, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_trackTo, [l_reason],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_trackToDXY, [l_dx, l_dy],
    [nop]).

    
jmethod('JcRTSLayer', i, jm_isWaypointListEmptyOrOnlyTargets, [],
    [nop,
        ret(false)]).

    
jmethod('JcRTSLayer', i, jm_getTrackingEvent, [],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcRTSLayer', i, jm_buildingChase, [l_allbinaryLayer, l_cellPosition],
    [nop,
        ret(false)]).

    
jmethod('JcRTSLayer', i, jm_allStop, [],
    [nop]).

    
jmethod('JcRTSLayer', s, jm_getMinStaticType, [],
    [nop,
        ret(1)]).

    
jmethod('JcRTSLayer', s, jm_getMaxStaticType, [],
    [nop,
        ret(4)]).

    
jmethod('JcRTSLayer', s, jm_isRTSLayer, [l_layerInterface],
    [nop,
        if(and(cmp(ge, send(l_layerInterface, jm_getType, []), scall('JcRTSLayer', jm_getMinStaticType, [])), cmp(le, send(l_layerInterface, jm_getType, []), scall('JcRTSLayer', jm_getMaxStaticType, []))), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcRTSLayer', i, jm_implmentsTickableInterface, [],
    [nop,
        ret(true)]).

    
jmethod('JcRTSLayer', i, jm_implmentsGameInputInterface, [],
    [nop,
        ret(true)]).

    
jmethod('JcRTSLayer', i, jm_getRootName, [],
    [nop,
        ret(fld(this, f_rootName))]).

    
jmethod('JcRTSLayer', i, jm_getRotationAnimationInterface, [],
    [nop,
        ret(fld(this, f_indexedButShouldBeRotationAnimationInterface))]).

    
jmethod('JcRTSLayer', i, jm_setFrame, [l_index],
    [nop,
        do(send(send(this, jm_getRotationAnimationInterface, []), jm_setFrame, [l_index]))]).

    
jmethod('JcRTSLayer', i, jm_setRotationAnimationInterface, [l_rotationAnimationInterface],
    [nop,
        set(fld(this, f_indexedButShouldBeRotationAnimationInterface), l_rotationAnimationInterface)]).

