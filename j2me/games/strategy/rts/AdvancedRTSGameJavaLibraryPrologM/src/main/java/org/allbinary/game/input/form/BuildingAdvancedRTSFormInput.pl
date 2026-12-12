% Generated Code Do Not Modify

jclass('JcBuildingAdvancedRTSFormInput', 'JcBuildingRTSFormInput', [], [f_atLeastOneHouseGameNotificationEvent = null, f_BUILD_BUILDING_RTS_LAYER_EVENT = null], [], 'org.allbinary.game.input.form', class).

jmethod('JcBuildingAdvancedRTSFormInput', s, jclinit, [],
    [nop,
        do(scall('JcBuildingRTSFormInput', jclinit, []))]).

    
jmethod('JcBuildingAdvancedRTSFormInput', s, jnew, [l_groupInterface, l_isUnitProducer],
    [ret(alloc('JcBuildingAdvancedRTSFormInput', jinit_JcBuildingAdvancedRTSFormInput, [l_groupInterface, l_isUnitProducer], false))]).

jmethod('JcBuildingAdvancedRTSFormInput', i, jinit_JcBuildingAdvancedRTSFormInput, [l_groupInterface, l_isUnitProducer],
    [nop,
        do(nv(this, 'JcBuildingRTSFormInput', jinit_JcBuildingRTSFormInput, [l_groupInterface, l_isUnitProducer])),
        set(fld(this, f_BUILD_BUILDING_RTS_LAYER_EVENT), new('JcRTSLayerEvent', [sf('JcNullPathFindingLayer', 'NULL_PATH_FINDING_LAYER')])),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_atLeastOneHouseGameNotificationEvent), new('JcGameNotificationEvent', [this, "Build At Least One House First", send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcBuildingAdvancedRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcBuildingRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcBuildingRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_atLeastOneHouseGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcBuildingAdvancedRTSFormInput', i, jm_isPositionBlocked, [],
    [nop,
        if(or(send(scall('JcDropCellPositionHistory', jm_getInstance, []), jm_isCellPositionWithDrop, [send(this, jm_getSelectedGeographicCellPosition, [])]), send(scall('JcWaypointCellPositionHistory', jm_getInstance, []), jm_isCellPositionWithDrop, [send(this, jm_getSelectedGeographicCellPosition, [])])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcBuildingAdvancedRTSFormInput', i, jm_isBuildAttemptValid, [l_rtsPlayerLayerInterface, l_layerInterface],
    [nop,
        if(any([and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcRTSLayer')))]), [ret(sup(this, 'JcBuildingRTSFormInput', jm_isBuildAttemptValid, [l_rtsPlayerLayerInterface, l_layerInterface]))], []),
        local(l_advancedRTSPlayerLayerInterface, l_rtsPlayerLayerInterface),
        local(l_advancedPlayerOwnedRTSLayers, send(l_advancedRTSPlayerLayerInterface, jm_getAdvancedPlayerOwnedRTSLayers, [])),
        local(l_totalHouses, send(send(l_advancedPlayerOwnedRTSLayers, jm_getHouseList, []), jm_size, [])),
        if(and(cmp(lt, l_totalHouses, 1), cmp(lt, send(send(l_layerInterface, jm_getName, []), jm_indexOf, [" House"]), 0)), [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_atLeastOneHouseGameNotificationEvent)]))], []),
            ret(false)], []),
        ret(sup(this, 'JcBuildingRTSFormInput', jm_isBuildAttemptValid, [l_rtsPlayerLayerInterface, l_layerInterface]))]).

    
jmethod('JcBuildingAdvancedRTSFormInput', i, jm_add, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface],
    [nop,
        if(any([and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_layerInterface, null), not(inst(l_layerInterface, 'JcRTSLayer')))]), [ret(sup(this, 'JcBuildingRTSFormInput', jm_add, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface]))], []),
        do(send(fld(this, f_BUILD_BUILDING_RTS_LAYER_EVENT), jm_setRtsLayer, [l_layerInterface])),
        do(send(scall('JcBuildingEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_BUILD_BUILDING_RTS_LAYER_EVENT)])),
        if(send(l_rtsPlayerLayerInterface, jm_isLocalPlayer, []), [
            do(send(scall('JcLocalPlayerBuildingEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_BUILD_BUILDING_RTS_LAYER_EVENT)]))], []),
        do(sup(this, 'JcBuildingRTSFormInput', jm_add, [l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface]))]).

