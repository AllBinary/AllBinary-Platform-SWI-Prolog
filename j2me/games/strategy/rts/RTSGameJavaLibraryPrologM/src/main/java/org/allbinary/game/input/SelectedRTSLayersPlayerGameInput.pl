% Generated Code Do Not Modify

jclass('JcSelectedRTSLayersPlayerGameInput', 'JcPlayerGameInput', [], [f_inputProcessorArray = null, f_list = null, f_isSingleKeyProcessing = false, f_selectedRTSLayersList = null, f_preSelectedRTSLayersList = null, f_paintSelectedRTSLayersList = null, f_rtsPlayerLayerInterface = null, f_selectRTSLayerVisitorInterface = null, f_upgradeGameNotificationEvent = null, f_noMoneyGameNotificationEvent = null, f_downgradeGameNotificationEvent = null], [], 'org.allbinary.game.input', class).

jmethod('JcSelectedRTSLayersPlayerGameInput', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, []))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', s, jnew, [l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_list, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface],
    [ret(alloc('JcSelectedRTSLayersPlayerGameInput', jinit_JcSelectedRTSLayersPlayerGameInput, [l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_list, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface], false))]).

jmethod('JcSelectedRTSLayersPlayerGameInput', i, jinit_JcSelectedRTSLayersPlayerGameInput, [l_towerInfoPaintable, l_rtsPlayerLayerInterface, l_list, l_playerInputId, l_selectRTSLayerVisitorFactoryInterface],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [l_list, new('JcBasicArrayListD', []), l_playerInputId])),
        set(fld(this, f_inputProcessorArray), newarr([fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)], null)),
        set(fld(this, f_isSingleKeyProcessing), or(send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)]), send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_PRESS)]))),
        set(fld(this, f_selectedRTSLayersList), new('JcBasicArrayListD', [])),
        set(fld(this, f_preSelectedRTSLayersList), new('JcBasicArrayListD', [])),
        set(fld(this, f_paintSelectedRTSLayersList), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        do(send(this, jm_initInputProcessors, [])),
        set(fld(this, f_rtsPlayerLayerInterface), l_rtsPlayerLayerInterface),
        set(fld(this, f_list), l_list),
        set(fld(this, f_selectRTSLayerVisitorInterface), send(l_selectRTSLayerVisitorFactoryInterface, jm_create, [this])),
        local(l_smallIntegerSingletonFactory, scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_upgradeGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_UPGRADE), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_noMoneyGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NO_MONEY), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)])),
        set(fld(this, f_downgradeGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_DOWNGRADE), send(l_smallIntegerSingletonFactory, jm_getAt, [2]), fld(l_basicColorFactory, f_PINK), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_upgradeGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_noMoneyGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_downgradeGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_isSelected, [l_rtsLayer],
    [nop,
        if(send(fld(this, f_selectedRTSLayersList), jm_contains, [l_rtsLayer]), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_upgrade, [],
    [nop,
        local(l_anyChanged, false),
        for([local(l_index, bin(i, sub, send(fld(this, f_selectedRTSLayersList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_rtsLayer, send(fld(this, f_selectedRTSLayersList), jm_get, [l_index])),
            if(send(l_rtsLayer, jm_isUpgradeable, []), [
                local(l_capital, send(fld(this, f_rtsPlayerLayerInterface), jm_getCapital, [])),
                local(l_upgradeCost, send(l_rtsLayer, jm_getUpgradeCost, [])),
                if(cmp(le, l_upgradeCost, send(l_capital, jm_getTotalMoney, [])), [
                    set(l_anyChanged, true),
                    do(send(fld(this, f_rtsPlayerLayerInterface), jm_add, [scall('JcUpgradeSound', jm_getInstance, [])])),
                    do(send(l_rtsLayer, jm_upgrade, [])),
                    do(send(l_capital, jm_removeMoney, [l_upgradeCost])),
                    if(not(send(fld(this, f_rtsPlayerLayerInterface), jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                        do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_upgradeGameNotificationEvent)]))], [])], [
                    do(send(fld(this, f_rtsPlayerLayerInterface), jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
                    if(not(send(fld(this, f_rtsPlayerLayerInterface), jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                        do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_noMoneyGameNotificationEvent)]))], [])])], [])]),
        if(l_anyChanged, [
            local(l_rtsPlayerGameInput, send(fld(this, f_rtsPlayerLayerInterface), jm_getPlayerGameInput, [])),
            do(send(l_rtsPlayerGameInput, jm_updatePaintable, []))], [])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_downgrade, [],
    [nop,
        local(l_anyChanged, false),
        for([local(l_index, send(fld(this, f_selectedRTSLayersList), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_rtsLayer, send(fld(this, f_selectedRTSLayersList), jm_get, [l_index])),
            if(send(l_rtsLayer, jm_isDowngradeable, []), [
                set(l_anyChanged, true),
                do(send(fld(this, f_rtsPlayerLayerInterface), jm_add, [scall('JcDowngradeSound', jm_getInstance, [])])),
                local(l_downgradeCost, send(l_rtsLayer, jm_getDowngradeCost, [])),
                do(send(l_rtsLayer, jm_downgrade, [])),
                local(l_capital, send(fld(this, f_rtsPlayerLayerInterface), jm_getCapital, [])),
                do(send(l_capital, jm_addMoney, [l_downgradeCost])),
                if(not(send(fld(this, f_rtsPlayerLayerInterface), jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                    do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_downgradeGameNotificationEvent)]))], [])], [])]),
        if(l_anyChanged, [
            local(l_rtsPlayerGameInput, send(fld(this, f_rtsPlayerLayerInterface), jm_getPlayerGameInput, [])),
            do(send(l_rtsPlayerGameInput, jm_updatePaintable, []))], [])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_initInputProcessors, [],
    [nop,
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM1')), new('JcSelectedRTSLayersPlayerUpgradeGameInputProcessor', [this])),
        set(idx(fld(this, f_inputProcessorArray), sf('JcCanvas', 'KEY_NUM3')), new('JcSelectedRTSLayersPlayerDowngradeGameInputProcessor', [this])),
        do(scall('JcGameInputProcessorUtil', jm_init, [fld(this, f_inputProcessorArray)]))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_processInputKey, [l_key],
    [nop,
        if(ne(fld(this, f_selectedRTSLayersList), null), [
            do(send(idx(fld(this, f_inputProcessorArray), l_key), jm_processEvent, [scall('JcAllBinaryGameLayerManager', jm_getNullInstance, []), sf('JcGameKeyEvent', 'NONE')]))], [])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_processInput, [l_layerManager],
    [nop,
        try([
            local(l_size, send(fld(this, f_list), jm_size, [])),
            local(l_key, 0),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                local(l_gameKeyEvent, send(fld(this, f_list), jm_get, [l_index])),
                set(l_key, send(l_gameKeyEvent, jm_getKey, [])),
                do(send(this, jm_processInputKey, [l_key]))]),
            if(fld(this, f_isSingleKeyProcessing), [
                do(send(this, jm_clear, []))], [
                do(send(this, jm_update, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_PROCESS_INPUT), l_e]))])], none)]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_getSelectedBasicArrayList, [],
    [nop,
        ret(fld(this, f_selectedRTSLayersList))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_addSelectedRTSLayer, [l_selectedLayer],
    [nop,
        set(fld(this, f_paintSelectedRTSLayersList), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        if(eq(l_selectedLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            do(send(this, jm_deselectAll, [])),
            do(send(fld(this, f_selectedRTSLayersList), jm_clear, []))], [
            if(not(send(fld(this, f_selectedRTSLayersList), jm_contains, [l_selectedLayer])), [
                do(send(fld(this, f_selectedRTSLayersList), jm_add, [l_selectedLayer]))], [])]),
        set(fld(this, f_paintSelectedRTSLayersList), fld(this, f_selectedRTSLayersList))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_setSelectedRTSLayer, [l_selectedLayer],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Selected Layer: "])),
        if(ne(l_selectedLayer, null), [
            do(send(l_stringBuffer, jm_append, [send(l_selectedLayer, jm_getName, [])]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "setSelectedRTSLayer"])),
        set(fld(this, f_paintSelectedRTSLayersList), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])),
        do(send(fld(this, f_selectRTSLayerVisitorInterface), jm_visit, [l_selectedLayer])),
        do(send(this, jm_deselectAll, [])),
        if(cmp(gt, send(fld(this, f_selectedRTSLayersList), jm_size, []), 0), [
            do(send(send(this, jm_getPreSelectedRTSLayersList, []), jm_clear, [])),
            local(l_tempList, send(this, jm_getPreSelectedRTSLayersList, [])),
            set(fld(this, f_preSelectedRTSLayersList), fld(this, f_selectedRTSLayersList)),
            set(fld(this, f_selectedRTSLayersList), l_tempList),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Preselected: "]), jm_append, [send(fld(this, f_preSelectedRTSLayersList), jm_toString, [])]), jm_toString, []), this, "setSelectedRTSLayer"]))], []),
        if(ne(l_selectedLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), [
            do(send(fld(this, f_selectedRTSLayersList), jm_add, [l_selectedLayer]))], []),
        set(fld(this, f_paintSelectedRTSLayersList), fld(this, f_selectedRTSLayersList))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_getLastSelectedRtsLayer, [],
    [nop,
        if(send(this, jm_isAnyRTSLayerSelected, []), [
            ret(send(fld(this, f_selectedRTSLayersList), jm_get, [bin(i, sub, send(fld(this, f_selectedRTSLayersList), jm_size, []), 1)]))], [
            ret(scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_selectAllPreselected, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Select all Preselected: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_preSelectedRTSLayersList), jm_toString, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "selectAllPreselected"])),
        for([local(l_index, bin(i, sub, send(fld(this, f_preSelectedRTSLayersList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_rtsLayer, send(fld(this, f_preSelectedRTSLayersList), jm_get, [l_index])),
            do(send(l_rtsLayer, jm_select, []))])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_deselectAllPreselected, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Deselect all Preselected: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_preSelectedRTSLayersList), jm_toString, [])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "deselectAllPreselected"])),
        for([local(l_index, bin(i, sub, send(fld(this, f_preSelectedRTSLayersList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_rtsLayer, send(fld(this, f_preSelectedRTSLayersList), jm_get, [l_index])),
            do(send(l_rtsLayer, jm_deselect, []))]),
        do(send(fld(this, f_preSelectedRTSLayersList), jm_clear, []))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_deselectAll, [],
    [nop,
        for([local(l_index, bin(i, sub, send(fld(this, f_selectedRTSLayersList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_rtsLayer, send(fld(this, f_selectedRTSLayersList), jm_get, [l_index])),
            do(send(l_rtsLayer, jm_deselect, []))])]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_isAnyRTSLayerSelected, [],
    [nop,
        if(eq(send(fld(this, f_selectedRTSLayersList), jm_size, []), 0), [
            ret(false)], []),
        ret(true)]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_getPaintSelectedRTSLayersList, [],
    [nop,
        ret(fld(this, f_paintSelectedRTSLayersList))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInput', i, jm_getPreSelectedRTSLayersList, [],
    [nop,
        ret(fld(this, f_preSelectedRTSLayersList))]).

