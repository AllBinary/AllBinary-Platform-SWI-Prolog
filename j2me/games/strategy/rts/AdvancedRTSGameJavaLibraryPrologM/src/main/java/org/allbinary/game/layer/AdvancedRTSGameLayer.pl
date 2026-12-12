% Generated Code Do Not Modify

jclass('JcAdvancedRTSGameLayer', 'JcRTSLayer', ['JcDestroyedEventListenerInterface'], [f_shakeListener = null, f_vibration = null, f_duration = 0, f_parentLayer = null, f_waypointBehaviorBase = null], [], 'org.allbinary.game.layer', class).

jmethod('JcAdvancedRTSGameLayer', s, jclinit, [],
    [nop,
        do(scall('JcRTSLayer', jclinit, []))]).

    
jmethod('JcAdvancedRTSGameLayer', s, jm_createSimulated, [],
    [nop,
        local(l_nullAnimationInterfaceFactoryInterface, scall('JcNullAnimationFactory', jm_getFactoryInstance, [])),
        local(l_nullIndexedAnimationInterfaceFactoryInterface, scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, [])),
        ret(new('JcAdvancedRTSGameLayer', [sf('JcRemoteInfo', 'REMOTE_INFO'), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER'), scall('JcAdvancedRTSProperties', jm_createPropertiesSimulated, []), fld(scall('JcGroupFactory', jm_getInstance, []), f_NULL_GROUP_ARRAY), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcHealth', 'NULL_HEALTH'), scall('JcNullRTSFormInputFactory', jm_getInstance, []), l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullAnimationInterfaceFactoryInterface, l_nullIndexedAnimationInterfaceFactoryInterface, scall('JcNullIndexedAnimationFactory', jm_getFactoryInstance, []), sf('JcRectangleFactory', 'SINGLETON'), 0, 0, new('JcTileLayerPositionIntoViewPosition', [])]))]).

    
jmethod('JcAdvancedRTSGameLayer', s, jnew, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition],
    [ret(alloc('JcAdvancedRTSGameLayer', jinit_JcAdvancedRTSGameLayer, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition], false))]).

jmethod('JcAdvancedRTSGameLayer', i, jinit_JcAdvancedRTSGameLayer, [l_remoteInfo, l_parentLayer, l_advancedRTSProperties, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition],
    [nop,
        do(nv(this, 'JcRTSLayer', jinit_JcRTSLayer, [l_remoteInfo, l_groupInterface, l_rootName, l_name, l_healthInterface, l_rtsFormInput, l_animationInterfaceFactoryInterface, l_emptyAnimationInterfaceFactoryInterface, l_baseAnimationInterfaceFactoryInterface, l_buildAnimationInterfaceFactoryInterface, l_verticleBuildAnimationInterfaceFactoryInterface, l_proceduralAnimationInterfaceFactoryInterface, l_rectangle, l_x, l_y, l_viewPosition])),
        set(fld(this, f_parentLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')),
        set(fld(this, f_waypointBehaviorBase), scall('JcNullTickable', jm_getInstance, [])),
        do(send(this, jm_setVisible, [false])),
        do(send(this, jm_setWaypointBehavior, [new('JcWaypointBehaviorBase', [])])),
        set(fld(this, f_shakeListener), fld(l_advancedRTSProperties, f_shakeListener)),
        set(fld(this, f_vibration), fld(l_advancedRTSProperties, f_vibration)),
        set(fld(this, f_duration), fld(l_advancedRTSProperties, f_duration)),
        do(send(this, jm_setParentLayer, [l_parentLayer]))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_updateWaypointBehavior, [l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcRTSLayer', jm_updateWaypointBehavior, [l_geographicMapInterface]))], []),
        do(sup(this, 'JcRTSLayer', jm_updateWaypointBehavior, [l_geographicMapInterface])),
        do(send(send(send(this, jm_getWaypointBehavior, []), jm_getWaypoint, []), jm_setAllBinaryGameLayerManager, [fld(this, f_allBinaryGameLayerManagerP)]))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_initVisibility, [l_rtsPlayerLayerInterface],
    [nop,
        local(l_advancedRTSPlayerLayerInterface, l_rtsPlayerLayerInterface),
        if(or(send(l_advancedRTSPlayerLayerInterface, jm_isLocalPlayer, []), eq(send(l_advancedRTSPlayerLayerInterface, jm_getGameType, []), fld(scall('JcGameTypeFactory', jm_getInstance, []), f_BOT))), [
            do(send(this, jm_setVisible, [true]))], [
            do(send(this, jm_setVisible, [false]))])]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_construct, [l_rtsPlayerLayerInterface],
    [nop,
        do(sup(this, 'JcRTSLayer', jm_construct, [l_rtsPlayerLayerInterface])),
        do(send(this, jm_initVisibility, [l_rtsPlayerLayerInterface])),
        do(send(scall('JcBuildingEventHandler', jm_getInstance, []), jm_addListenerInterface, [send(send(this, jm_getWaypointBehavior, []), jm_getWaypoint, [])]))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_setDestroyed, [l_destroyed],
    [nop,
        do(sup(this, 'JcRTSLayer', jm_setDestroyed, [l_destroyed])),
        if(send(this, jm_isDestroyed, []), [
            do(send(scall('JcBuildingEventHandler', jm_getInstance, []), jm_removeListener, [send(send(this, jm_getWaypointBehavior, []), jm_getWaypoint, [])])),
            do(send(scall('JcBuildingEventHandler', jm_getInstance, []), jm_removeListener, [this])),
            do(send(scall('JcDestroyedEventHandler', jm_getInstance, []), jm_addListener, [this])),
            do(send(scall('JcRTSLayerUtil', jm_getInstance, []), jm_destroyAndClear, [send(send(this, jm_getWaypointBehavior, []), jm_getOwnedWaypointList, [])]))], [])]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_getParentLayer, [],
    [nop,
        ret(fld(this, f_parentLayer))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_setParentLayer, [l_parentLayer],
    [nop,
        set(fld(this, f_parentLayer), l_parentLayer)]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_getWaypointBehavior, [],
    [nop,
        ret(fld(this, f_waypointBehaviorBase))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_setWaypointBehavior, [l_unitWaypointHelper],
    [nop,
        set(fld(this, f_waypointBehaviorBase), l_unitWaypointHelper)]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_getWaypointLogHelper, [],
    [nop,
        ret(fld(this, f_waypointLogHelperP))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_getWaypoint2LogHelper, [],
    [nop,
        ret(fld(this, f_waypoint2LogHelperP))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_getWaypointRunnableLogHelper, [],
    [nop,
        ret(fld(this, f_waypointRunnableLogHelperP))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_shouldAddWaypointFromBuilding, [],
    [nop,
        if(ne(fld(this, f_parentLayer), sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')), [
            local(l_parentAdvancedRTSGameLayer, fld(this, f_parentLayer)),
            if(ne(send(l_parentAdvancedRTSGameLayer, jm_getType, []), 1), [
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_isWaypointListEmptyOrOnlyTargets, [],
    [nop,
        if(ne(send(this, jm_getType, []), 1), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_buildingChase, [l_allbinaryLayer, l_cellPosition],
    [nop,
        if(any([and(ne(l_allbinaryLayer, null), not(inst(l_allbinaryLayer, 'JcAllBinaryLayer'))), and(ne(l_cellPosition, null), not(inst(l_cellPosition, 'JcGeographicMapCellPosition')))]), [ret(sup(this, 'JcRTSLayer', jm_buildingChase, [l_allbinaryLayer, l_cellPosition]))], []),
        local(l_geographicMapCellPosition, send(this, jm_getCurrentGeographicMapCellPosition, [])),
        local(l_buildingDirection, send(scall('JcGeographicMapDirectionUtil', jm_getInstance, []), jm_getDirectionFromCellPositionToAdjacentCellPosition, [l_geographicMapCellPosition, l_cellPosition])),
        local(l_angleInfo, send(send(this, jm_getRotationAnimationInterface, []), jm_getAngleInfoP, [])),
        local(l_angle, send(scall('JcFrameUtil', jm_getInstance, []), jm_adjustAngleToFrameAngle, [bin(i, add, conv(i, send(l_angleInfo, jm_getAngle, [])), 90)])),
        local(l_gameKeyEventFactory, scall('JcGameKeyEventFactory', jm_getInstance, [])),
        if(eq(l_buildingDirection, fld(scall('JcDirectionFactory', jm_getInstance, []), f_UP)), [
            do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingAbove, [this])),
            if(and(cmp(gt, l_angle, 180), cmp(lt, l_angle, 360)), [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseLeft, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'LEFT')])])),
                if(cmp(le, l_angle, 190), [
                    ret(true)], [])], [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseRight, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'RIGHT')])])),
                if(cmp(ge, l_angle, 170), [
                    ret(true)], [])])], [
            if(eq(l_buildingDirection, fld(scall('JcDirectionFactory', jm_getInstance, []), f_DOWN)), [
            do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingDown, [this])),
            if(and(cmp(gt, l_angle, 180), cmp(lt, l_angle, 360)), [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseLeft, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'RIGHT')])])),
                if(cmp(gt, l_angle, 315), [
                    ret(true)], [])], [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseRight, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'LEFT')])])),
                if(cmp(lt, l_angle, 45), [
                    ret(true)], [])])], [
            if(eq(l_buildingDirection, fld(scall('JcDirectionFactory', jm_getInstance, []), f_LEFT)), [
            do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingLeft, [])),
            if(and(cmp(gt, l_angle, 90), cmp(lt, l_angle, 270)), [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseDown, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'LEFT')])])),
                if(cmp(lt, l_angle, 135), [
                    ret(true)], [])], [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseUp, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'RIGHT')])])),
                if(cmp(gt, l_angle, 45), [
                    ret(true)], [])])], [
            if(eq(l_buildingDirection, fld(scall('JcDirectionFactory', jm_getInstance, []), f_RIGHT)), [
            do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingRight, [])),
            if(and(cmp(gt, l_angle, 90), cmp(lt, l_angle, 270)), [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseDown, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'RIGHT')])])),
                if(cmp(gt, l_angle, 225), [
                    ret(true)], [])], [
                do(send(fld(this, f_rtsLayer2LogHelper), jm_buildingChaseUp, [this, l_angle])),
                do(send(send(this, jm_getGameKeyEventList, []), jm_add, [send(l_gameKeyEventFactory, jm_getInstanceForKey, [this, sf('JcCanvas', 'LEFT')])])),
                if(and(cmp(lt, l_angle, 315), cmp(gt, l_angle, 180)), [
                    ret(true)], [])])], [
            ret(true)])])])]),
        ret(false)]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_getSurroundingGeographicMapCellPositionList, [],
    [nop,
        local(l_geographicMapCompositeInterface, fld(this, f_allBinaryGameLayerManagerP)),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_geographicMapCellPositionAreaBase), jm_update, [l_geographicMapInterface])),
        ret(send(fld(this, f_geographicMapCellPositionAreaBase), jm_getSurroundingGeographicMapCellPositionList, []))]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_setSelected, [l_selected],
    [nop,
        do(sup(this, 'JcRTSLayer', jm_setSelected, [l_selected])),
        if(fld(this, f_debug), [
            if(l_selected, [
                set(fld(this, f_waypointLogHelperP), scall('JcWaypointSelectedLogHelper', jm_getInstance, [])),
                set(fld(this, f_waypoint2LogHelperP), scall('JcWaypoint2SelectedLogHelper', jm_getInstance, [])),
                set(fld(this, f_waypointRunnableLogHelperP), scall('JcWaypointRunnableSelectedLogHelper', jm_getInstance, []))], [
                set(fld(this, f_waypointLogHelperP), scall('JcWaypointLogHelper', jm_getInstance, [])),
                set(fld(this, f_waypoint2LogHelperP), scall('JcWaypoint2LogHelper', jm_getInstance, [])),
                set(fld(this, f_waypointRunnableLogHelperP), scall('JcWaypointRunnableLogHelper', jm_getInstance, []))])], [])]).

    
jmethod('JcAdvancedRTSGameLayer', i, jm_onDestroyed, [l_destroyedEvent],
    [nop,
        try([
            local(l_layerInterface, send(l_destroyedEvent, jm_getLayerInterface, [])),
            if(eq(l_layerInterface, this), [
                do(send(scall('JcDestroyedEventHandler', jm_getInstance, []), jm_removeListener, [this])),
                local(l_waypoint, send(send(this, jm_getWaypointBehavior, []), jm_getWaypoint, [])),
                do(send(l_waypoint, jm_reset, []))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "onDestroyed", l_e]))])], none)]).

