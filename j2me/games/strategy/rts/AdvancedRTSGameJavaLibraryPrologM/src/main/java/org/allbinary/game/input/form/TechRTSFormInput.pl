% Generated Code Do Not Modify

jclass('JcTechRTSFormInput', 'JcRTSFormInput', [], [f_EVENT = null, f_noMoneyGameNotificationEvent = null], [], 'org.allbinary.game.input.form', class).

jmethod('JcTechRTSFormInput', s, jclinit, [],
    [nop,
        do(scall('JcRTSFormInput', jclinit, []))]).

    
jmethod('JcTechRTSFormInput', s, jnew, [l_groupInterface],
    [ret(alloc('JcTechRTSFormInput', jinit_JcTechRTSFormInput, [l_groupInterface], false))]).

jmethod('JcTechRTSFormInput', i, jinit_JcTechRTSFormInput, [l_groupInterface],
    [nop,
        do(nv(this, 'JcRTSFormInput', jinit_JcRTSFormInput, [l_groupInterface])),
        set(fld(this, f_EVENT), new('JcAllBinaryEventObject', [this])),
        local(l_basicColorFactory, scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_noMoneyGameNotificationEvent), new('JcGameNotificationEvent', [this, fld(scall('JcRTSGameStrings', jm_getInstance, []), f_NO_MONEY), send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [2]), fld(l_basicColorFactory, f_WHITE), fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcTechRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        do(send(fld(this, f_noMoneyGameNotificationEvent), jm_setBasicColorP, [send(l_geographicMapInterface, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcTechRTSFormInput', i, jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_itemIndex]))], []),
        do(sup(this, 'JcRTSFormInput', jm_process, [l_layerManager])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        local(l_stringMaker, new('JcStringMaker', [])),
        local(l_technologyRTSInterfaceImageItem, l_item),
        local(l_rtsInterface, send(l_technologyRTSInterfaceImageItem, jm_getRtsInterface, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(l_stringMaker, jm_append, ["isUpgradeable: "]), jm_appendboolean, [send(l_rtsInterface, jm_isUpgradeable, [])]), jm_toString, []), this, fld(l_commonStrings, f_PROCESS)])),
        if(send(l_rtsInterface, jm_isUpgradeable, []), [
            local(l_cost, send(l_rtsInterface, jm_getUpgradeCost, [])),
            local(l_capital, send(l_rtsPlayerLayerInterface, jm_getCapital, [])),
            do(send(l_stringMaker, jm_delete, [0, send(l_stringMaker, jm_length, [])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(l_stringMaker, jm_appendint, [l_cost]), jm_append, ["<="]), jm_appendint, [send(l_capital, jm_getTotalMoney, [])]), jm_toString, []), this, fld(l_commonStrings, f_PROCESS)])),
            if(cmp(le, l_cost, send(l_capital, jm_getTotalMoney, [])), [
                do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcBuildingSound', jm_getInstance, [])])),
                do(send(l_capital, jm_removeMoney, [l_cost])),
                do(send(l_rtsInterface, jm_upgrade, [])),
                do(send(l_technologyRTSInterfaceImageItem, jm_update, [])),
                do(send(scall('JcTechEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_EVENT)]))], [
                do(send(l_rtsPlayerLayerInterface, jm_add, [scall('JcErrorSound', jm_getInstance, [])])),
                if(not(send(l_rtsPlayerLayerInterface, jm_implmentsArtificialIntelligenceCompositeInterface, [])), [
                    do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_noMoneyGameNotificationEvent)]))], [])])], [])]).

