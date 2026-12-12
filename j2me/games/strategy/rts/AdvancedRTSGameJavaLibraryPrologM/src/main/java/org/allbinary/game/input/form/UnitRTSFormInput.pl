% Generated Code Do Not Modify

jclass('JcUnitRTSFormInput', 'JcRTSFormInput', [], [f_noMoneyGameNotificationEvent = null, f_newUnitGameNotificationEvent = null], ['DECAL_ID' = null], 'org.allbinary.game.input.form', class).

jmethod('JcUnitRTSFormInput', s, jclinit, [],
    [nop,
        do(scall('JcRTSFormInput', jclinit, [])),
        set(sf('JcUnitRTSFormInput', 'DECAL_ID'), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [23]))]).

    
jmethod('JcUnitRTSFormInput', s, jnew, [l_groupInterface],
    [ret(alloc('JcUnitRTSFormInput', jinit_JcUnitRTSFormInput, [l_groupInterface], false))]).

jmethod('JcUnitRTSFormInput', i, jinit_JcUnitRTSFormInput, [l_groupInterface],
    [nop,
        do(nv(this, 'JcRTSFormInput', jinit_JcRTSFormInput, [l_groupInterface])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_noMoneyGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NO_MONEY), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_newUnitGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NEW_UNIT), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        do(send(send(this, jm_getHashtable, []), jm_put, [sf('JcWorkWaypoint', 'ID'), send(l_smallIntegerSingletonFactory, jm_getAt, [50])]))]).

    
jmethod('JcUnitRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_noMoneyGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_newUnitGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcUnitRTSFormInput', i, jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex]))], []),
        do(sup(this, 'JcRTSFormInput', jm_process, [l_layerManager])),
        local(l_associatedRtsLayer2, l_associatedRtsLayer),
        local(l_geographicMapCellPositionArea, fld(l_associatedRtsLayer2, f_geographicMapCellPositionAreaBase)),
        local(l_geographicMapCellPosition, send(l_geographicMapCellPositionArea, jm_getNextSurroundingGeographicMapCellPosition, [])),
        do(send(send(this, jm_getHashtable, []), jm_put, [sf('JcLayer', 'ID'), l_associatedRtsLayer])),
        do(send(send(this, jm_getHashtable, []), jm_put, [sf('JcUnitRTSFormInput', 'DECAL_ID'), send(l_rtsPlayerLayerInterface, jm_getDecalBasicColor, [])])),
        if(eq(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            set(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex), send(this, jm_getInstance, [l_layerManager, l_item, l_geographicMapCellPosition]))], [
            local(l_selectedCellPoint, send(l_geographicMapCellPosition, jm_getPoint, [])),
            local(l_positionedLayer, idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex)),
            do(send(l_positionedLayer, jm_setPosition, [send(l_selectedCellPoint, jm_getX, []), send(l_selectedCellPoint, jm_getY, []), send(l_positionedLayer, jm_getZP, [])])),
            local(l_geographicMapCompositeInterface, fld(l_positionedLayer, f_allBinaryGameLayerManagerP)),
            local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
            do(send(fld(l_positionedLayer, f_geographicMapCellPositionAreaBase), jm_update, [l_geographicMapInterface]))]),
        local(l_cellPoint, send(l_geographicMapCellPosition, jm_getMidPoint, [])),
        local(l_rtsLayer, idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_itemIndex)),
        do(send(l_rtsLayer, jm_setPosition, [bin(i, sub, send(l_cellPoint, jm_getX, []), send(l_rtsLayer, jm_getHalfWidth, [])), bin(i, sub, send(l_cellPoint, jm_getY, []), send(l_rtsLayer, jm_getHalfHeight, [])), send(l_rtsLayer, jm_getZP, [])])),
        do(send(this, jm_attemptBuild, [l_associatedRtsLayer2, l_rtsPlayerLayerInterface, l_layerManager, l_rtsLayer, l_itemIndex]))]).

    
jmethod('JcUnitRTSFormInput', i, jm_attemptBuild, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_layerInterface, l_itemIndex],
    [nop,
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
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcBuildingSound', jm_getInstance, [])])),
            do(send(l_capital, jm_removeMoney, [l_cost])),
            do(send(scall('JcAssignWaypointsUtil', jm_getInstance, []), jm_set, [l_layerInterface, l_associatedRtsLayer])),
            do(send(l_layerManager, jm_appendAt, [l_layerInterface, sf('JcPlayersSingletonFactory', 'total')])),
            local(l_advancedRTSPlayerLayerInterface, l_rtsPlayerLayerInterface),
            local(l_advancedPlayerOwnedRTSLayers, send(l_advancedRTSPlayerLayerInterface, jm_getAdvancedPlayerOwnedRTSLayers, [])),
            do(send(l_advancedPlayerOwnedRTSLayers, jm_addUnit, [l_layerInterface])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_newUnitGameNotificationEvent)]))], [])], [
            do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
            if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_noMoneyGameNotificationEvent)]))], [])])]).

