% Generated Code Do Not Modify

jclass('JcBuildingLayer', 'JcAdvancedRTSGameLayer', ['JcRotationAnimationInterfaceCompositeInterface', 'JcTrackingEventListenerInterface'], [f_buildingLevelCost = 0, f_productivity = 0, f_efficiency = 0, f_efficiencyPerLevel = 0, f_trackingEvent = null, f_damageFloaters = null, f_damageFloatersPaintableInterface = null, f_healthBar = null, f_pathsHashtable = null, f_local = false, f_timeDelayHelper = null], [], 'org.allbinary.game.layer.building', class).

jmethod('JcBuildingLayer', s, jclinit, [],
    [nop,
        do(scall('JcAdvancedRTSGameLayer', jclinit, []))]).

    
jmethod('JcBuildingLayer', s, jm_createSimulated, [],
    [nop,
        local(l_nullAnimationInterfaceFactoryInterface, scall('JcNullAnimationFactory', jm_getFactoryInstance, [])),
        local(l_nullIndexedAnimationInterfaceFactoryInterface, scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, [])),
        ret(new('JcBuildingLayer', [sf('JcRemoteInfo', 'REMOTE_INFO'), scall('JcSimulatedBuildingPropertiesFactory', jm_getInstance, []), scall('JcAdvancedRTSProperties', jm_createPropertiesSimulated, []), fld(scall('JcGroupFactory', jm_getInstance, []), f_NULL_GROUP_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcHealth', 'NULL_HEALTH'), scall('JcNullRTSFormInputFactory', jm_getInstance, []), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, []), sf('JcRectangleFactory', 'SINGLETON'), 0, 0]))]).

    
jmethod('JcBuildingLayer', s, jnew, [l_remoteInfo, l_buildingPropertiesFactory, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [ret(alloc('JcBuildingLayer', jinit_JcBuildingLayer, [l_remoteInfo, l_buildingPropertiesFactory, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y], false))]).

jmethod('JcBuildingLayer', i, jinit_JcBuildingLayer, [l_remoteInfo, l_buildingPropertiesFactory, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y],
    [nop,
        do(nv(this, 'JcAdvancedRTSGameLayer', jinit_JcAdvancedRTSGameLayer, [l_remoteInfo, sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'), l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, new('JcTileLayerPositionIntoViewPosition', [])])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [3000])),
        do(send(this, jm_setCollidableInferface, [new('JcCollidableRTSBehavior', [true])])),
        do(send(send(this, jm_getWaypointBehavior, []), jm_setWaypoint, [new('JcWaypoint', [this, scall('JcSelectSound', jm_getInstance, [])])])),
        set(fld(this, f_damageFloaters), send(l_buildingPropertiesFactory, jm_getDamageFloaters, [this])),
        set(fld(this, f_damageFloatersPaintableInterface), fld(l_buildingPropertiesFactory, f_damageFloatersPaintableInterface)),
        set(fld(this, f_healthBar), send(l_buildingPropertiesFactory, jm_getHealthBar, [this])),
        set(fld(this, f_pathsHashtable), send(l_buildingPropertiesFactory, jm_getHashtable, [])),
        do(send(this, jm_setMaxLevel, [30])),
        do(send(this, jm_setProductivity, [1])),
        do(send(this, jm_setEfficiency, [send(this, jm_calculateEfficiency, [])])),
        set(fld(this, f_efficiencyPerLevel), send(l_buildingPropertiesFactory, jm_getEfficiencyPerLevel, [this])),
        set(fld(this, f_efficiency), fld(this, f_efficiencyPerLevel)),
        do(send(this, jm_generateMoveOutOfBuildAreaPaths, [])),
        set(fld(this, f_trackingEvent), send(l_buildingPropertiesFactory, jm_getTrackingEvent, [this]))]).

    
jmethod('JcBuildingLayer', i, jm_initVisibility, [l_rtsPlayerLayerInterface],
    [nop,
        local(l_advancedRTSPlayerLayerInterface, l_rtsPlayerLayerInterface),
        if(send(l_advancedRTSPlayerLayerInterface, jm_isLocalPlayer, []), [
            set(fld(this, f_local), true),
            do(send(this, jm_addVisibility, []))], [
            set(fld(this, f_local), false)]),
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_initVisibility, [l_rtsPlayerLayerInterface]))]).

    
jmethod('JcBuildingLayer', i, jm_construct, [l_rtsPlayerLayerInterface],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_construct, [l_rtsPlayerLayerInterface])),
        do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcBuildingLayer', i, jm_onMovement, [l_trackingEvent],
    [nop,
        try([
            local(l_layerInterface, send(l_trackingEvent, jm_getLayerInterface, [])),
            if(ne(idx(send(l_layerInterface, jm_getGroupInterface, []), 0), idx(send(this, jm_getGroupInterface, []), 0)), [
                do(send(l_layerInterface, jm_onMovementFound, [fld(this, f_trackingEvent)]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onMovement", l_e]))])], none)]).

    
jmethod('JcBuildingLayer', i, jm_processBuiltTick, [l_allBinaryLayerManager],
    [nop,
        if(send(send(this, jm_getHealthInterface, []), jm_isDamaged, []), [
            do(send(this, jm_setAnimationInterface, [fld(this, f_destroyAnimationInterface)]))], []),
        if(not(send(send(this, jm_getHealthInterface, []), jm_isAlive, [])), [
            if(send(this, jm_isReadyForExplosion, []), [
                local(l_currentFrame, send(fld(this, f_destroyAnimationInterface), jm_getFrame, [])),
                local(l_size, bin(i, sub, send(fld(this, f_destroyAnimationInterface), jm_getSize, []), 1)),
                if(and(eq(l_currentFrame, l_size), not(send(fld(this, f_timeDelayHelper), jm_isTimeTNT, []))), [
                    if(not(send(send(this, jm_getHealthInterface, []), jm_isAlive, [])), [
                        do(send(this, jm_setDestroyed, [true]))], [])], [
                    do(send(fld(this, f_destroyAnimationInterface), jm_nextFrame, []))])], [
                do(send(this, jm_setAnimationInterface, [fld(this, f_destroyAnimationInterface)])),
                do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_add, [scall('JcExplosionBasicSound', jm_getInstance, [])])),
                do(send(fld(this, f_shakeListener), jm_onSmallShakeEvent, [])),
                do(send(fld(this, f_vibration), jm_vibrate, [fld(this, f_duration), 0, 0])),
                do(send(fld(this, f_timeDelayHelper), jm_setStartTimeTNT, [])),
                do(send(this, jm_setReadyForExplosion, [true]))])], [
            do(sup(this, 'JcAdvancedRTSGameLayer', jm_processBuiltTick, [l_allBinaryLayerManager]))]),
        do(send(fld(this, f_indexedButShouldBeRotationAnimationInterface), jm_nextFrame, []))]).

    
jmethod('JcBuildingLayer', i, jm_calculateEfficiency, [],
    [nop,
        ret(fld(this, f_efficiencyPerLevel))]).

    
jmethod('JcBuildingLayer', i, jm_getCost, [],
    [nop,
        local(l_total, send(scall('JcRTSLayerUtil', jm_getInstance, []), jm_getCostExponential, [conv(l, bin(i, mul, send(this, jm_getLevel, []), send(this, jm_getBuildingLevelCost, [])))])),
        ret(conv(i, l_total))]).

    
jmethod('JcBuildingLayer', i, jm_getDowngradeCost, [],
    [nop,
        local(l_downgradeCost, send(scall('JcRTSLayerUtil', jm_getInstance, []), jm_getCostExponential, [conv(l, bin(i, mul, bin(i, sub, send(this, jm_getLevel, []), 1), send(this, jm_getBuildingLevelCost, [])))])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str("Cost: "), str(l_downgradeCost)), this, "getDowngradeCost"])),
        ret(bin(i, div, bin(i, mul, conv(i, l_downgradeCost), 9), 10))]).

    
jmethod('JcBuildingLayer', i, jm_getUpgradeCost, [],
    [nop,
        local(l_upgradeCost, send(scall('JcRTSLayerUtil', jm_getInstance, []), jm_getCostExponential, [conv(l, bin(i, mul, bin(i, add, send(this, jm_getLevel, []), 1), send(this, jm_getBuildingLevelCost, [])))])),
        ret(conv(i, l_upgradeCost))]).

    
jmethod('JcBuildingLayer', i, jm_downgrade, [],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_downgrade, [])),
        do(send(this, jm_setProductivity, [bin(i, sub, send(this, jm_getProductivity, []), 1)])),
        do(send(this, jm_setEfficiency, [bin(i, sub, send(this, jm_getEfficiency, []), send(this, jm_calculateEfficiency, []))])),
        do(send(send(this, jm_getHealthInterface, []), jm_setMaxHealth, [bin(i, sub, send(send(this, jm_getHealthInterface, []), jm_getMaxHealth, []), bin(i, mul, bin(i, add, send(this, jm_getLevel, []), 1), 100))]))]).

    
jmethod('JcBuildingLayer', i, jm_upgrade, [],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_upgrade, [])),
        do(send(this, jm_setProductivity, [bin(i, add, send(this, jm_getProductivity, []), 1)])),
        do(send(this, jm_setEfficiency, [bin(i, add, send(this, jm_getEfficiency, []), send(this, jm_calculateEfficiency, []))])),
        do(send(send(this, jm_getHealthInterface, []), jm_setMaxHealth, [bin(i, add, send(send(this, jm_getHealthInterface, []), jm_getMaxHealth, []), bin(i, mul, send(this, jm_getLevel, []), 100))]))]).

    
jmethod('JcBuildingLayer', i, jm_getBuildingLevelCost, [],
    [nop,
        ret(fld(this, f_buildingLevelCost))]).

    
jmethod('JcBuildingLayer', i, jm_setBuildingLevelCost, [l_buildingLevelCost],
    [nop,
        set(fld(this, f_buildingLevelCost), l_buildingLevelCost)]).

    
jmethod('JcBuildingLayer', i, jm_getProductivity, [],
    [nop,
        ret(fld(this, f_productivity))]).

    
jmethod('JcBuildingLayer', i, jm_setProductivity, [l_productivity],
    [nop,
        set(fld(this, f_productivity), l_productivity)]).

    
jmethod('JcBuildingLayer', i, jm_getEfficiency, [],
    [nop,
        ret(fld(this, f_efficiency))]).

    
jmethod('JcBuildingLayer', i, jm_setEfficiency, [l_efficiency],
    [nop,
        set(fld(this, f_efficiency), l_efficiency)]).

    
jmethod('JcBuildingLayer', i, jm_generateMoveOutOfBuildAreaPaths, [],
    [nop,
        local(l_occupyList, send(fld(this, f_geographicMapCellPositionAreaBase), jm_getOccupyingGeographicMapCellPositionList, [])),
        local(l_surroundList, send(fld(this, f_geographicMapCellPositionAreaBase), jm_getSurroundingGeographicMapCellPositionList, [])),
        local(l_NO_DIRECTION, fld(scall('JcDirectionFactory', jm_getInstance, []), f_NO_DIRECTION)),
        local(l_geographicMapDirectionUtil, scall('JcGeographicMapDirectionUtil', jm_getInstance, [])),
        local(l_pathsList, null),
        local(l_occupyGeographicMapCellPosition, null),
        local(l_surroundGeographicMapCellPosition, null),
        local(l_list, null),
        for([local(l_index2, bin(i, sub, send(l_occupyList, jm_size, []), 1))], cmp(ge, l_index2, 0), [do(pre(l_index2, i, -1))], [
            set(l_pathsList, new('JcBasicArrayListD', [])),
            set(l_occupyGeographicMapCellPosition, send(l_occupyList, jm_get, [l_index2])),
            for([local(l_index, bin(i, sub, send(l_surroundList, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                set(l_surroundGeographicMapCellPosition, send(l_surroundList, jm_get, [l_index])),
                if(ne(send(l_geographicMapDirectionUtil, jm_getEightDirectionFromCellPositionToAdjacentCellPosition, [l_surroundGeographicMapCellPosition, l_occupyGeographicMapCellPosition]), l_NO_DIRECTION), [
                    set(l_list, new('JcBasicArrayListS', [1])),
                    do(send(l_list, jm_add, [l_surroundGeographicMapCellPosition])),
                    do(send(l_pathsList, jm_add, [l_list]))], [])]),
            do(send(fld(this, f_pathsHashtable), jm_put, [l_occupyGeographicMapCellPosition, l_pathsList]))])]).

    
jmethod('JcBuildingLayer', i, jm_getMoveOutOfBuildAreaPath, [l_geographicMapCellPosition],
    [nop,
        local(l_pathsList, send(fld(this, f_pathsHashtable), jm_get, [l_geographicMapCellPosition])),
        ret(l_pathsList)]).

    
jmethod('JcBuildingLayer', i, jm_getEndGeographicMapCellPositionList, [],
    [nop,
        ret(send(fld(this, f_geographicMapCellPositionAreaBase), jm_getSurroundingGeographicMapCellPositionList, []))]).

    
jmethod('JcBuildingLayer', i, jm_shouldHandleStartSameAsEnd, [],
    [nop,
        ret(false)]).

    
jmethod('JcBuildingLayer', i, jm_paint, [l_graphics],
    [nop,
        if(send(this, jm_isVisible, []), [
            do(sup(this, 'JcAdvancedRTSGameLayer', jm_paint, [l_graphics])),
            do(send(fld(this, f_damageFloatersPaintableInterface), jm_paint, [l_graphics])),
            do(send(fld(this, f_healthBar), jm_paint, [l_graphics]))], [])]).

    
jmethod('JcBuildingLayer', i, jm_damage, [l_damage, l_damageType],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_damage, [l_damage, l_damageType])),
        do(send(fld(this, f_damageFloaters), jm_add, [l_damage])),
        if(cmp(gt, l_damage, 0), [
            do(send(send(this, jm_getHealthInterface, []), jm_damage, [l_damage]))], [])]).

    
jmethod('JcBuildingLayer', i, jm_getDamage, [l_damageType],
    [nop,
        ret(0)]).

    
jmethod('JcBuildingLayer', i, jm_addVisibility, [],
    [nop,
        local(l_geographicMapCellPositionArea, fld(this, f_geographicMapCellPositionAreaBase)),
        local(l_occupyList, send(l_geographicMapCellPositionArea, jm_getOccupyingGeographicMapCellPositionList, [])),
        do(send(scall('JcVisibleCellPositionsSingleton', jm_getInstance, []), jm_addStationaryCellPositions, [l_occupyList])),
        local(l_surroundList, send(l_geographicMapCellPositionArea, jm_getSurroundingGeographicMapCellPositionList, [])),
        do(send(scall('JcVisibleCellPositionsSingleton', jm_getInstance, []), jm_addStationaryCellPositions, [l_surroundList]))]).

    
jmethod('JcBuildingLayer', i, jm_removeVisibility, [],
    [nop,
        local(l_occupyList, send(fld(this, f_geographicMapCellPositionAreaBase), jm_getOccupyingGeographicMapCellPositionList, [])),
        do(send(scall('JcVisibleCellPositionsSingleton', jm_getInstance, []), jm_removeStationaryCellPositions, [l_occupyList])),
        local(l_surroundList, send(fld(this, f_geographicMapCellPositionAreaBase), jm_getSurroundingGeographicMapCellPositionList, [])),
        do(send(scall('JcVisibleCellPositionsSingleton', jm_getInstance, []), jm_removeStationaryCellPositions, [l_surroundList]))]).

    
jmethod('JcBuildingLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_setDestroyed, [l_destroyed])),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_removeAll, [this])),
            do(send(scall('JcTrackingEventHandler', jm_getInstance, []), jm_removeListener, [this])),
            if(fld(this, f_local), [
                do(send(this, jm_removeVisibility, []))], []),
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

    
jmethod('JcBuildingLayer', i, jm_createHudPaintable, [],
    [nop,
        local(l_buildingInfoHudPaintable, scall('JcBuildingInfoHudPaintable', jm_getInstance, [])),
        do(send(l_buildingInfoHudPaintable, jm_setBasicColorP, [send(fld(this, f_allBinaryGameLayerManagerP), jm_getForegroundBasicColor, [])])),
        do(send(l_buildingInfoHudPaintable, jm_setRtsLayer, [this])),
        ret(l_buildingInfoHudPaintable)]).

    
jmethod('JcBuildingLayer', i, jm_getHudPaintable, [],
    [nop,
        local(l_buildingInfoHudPaintable, scall('JcBuildingInfoHudPaintable', jm_getInstance, [])),
        ret(l_buildingInfoHudPaintable)]).

    
jmethod('JcBuildingLayer', i, jm_getType, [],
    [nop,
        ret(scall('JcBuildingLayer', jm_getStaticType, []))]).

    
jmethod('JcBuildingLayer', s, jm_getStaticType, [],
    [nop,
        ret(2)]).

    
jmethod('JcBuildingLayer', i, jm_getRotationAnimationInterface, [],
    [nop,
        ret(sup(this, 'JcAdvancedRTSGameLayer', jm_getRotationAnimationInterface, []))]).

    
jmethod('JcBuildingLayer', i, jm_setFrame, [l_index],
    [nop,
        do(sup(this, 'JcAdvancedRTSGameLayer', jm_setFrame, [l_index]))]).

