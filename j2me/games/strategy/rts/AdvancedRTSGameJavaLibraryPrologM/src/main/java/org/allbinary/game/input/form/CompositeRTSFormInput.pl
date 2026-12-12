% Generated Code Do Not Modify

jclass('JcCompositeRTSFormInput', 'JcRTSFormInput', [], [f_rtsFormInputArray = null, f_itemIndex = null, f_isPrimaryWaypointCreator = false], [], 'org.allbinary.game.input.form', class).

jmethod('JcCompositeRTSFormInput', s, jclinit, [],
    [nop,
        do(scall('JcRTSFormInput', jclinit, []))]).

    
jmethod('JcCompositeRTSFormInput', s, jnew, [l_groupInterface, l_isPrimaryWaypointCreator, l_itemIndex],
    [ret(alloc('JcCompositeRTSFormInput', jinit_JcCompositeRTSFormInput, [l_groupInterface, l_isPrimaryWaypointCreator, l_itemIndex], false))]).

jmethod('JcCompositeRTSFormInput', i, jinit_JcCompositeRTSFormInput, [l_groupInterface, l_isPrimaryWaypointCreator, l_itemIndex],
    [nop,
        do(nv(this, 'JcRTSFormInput', jinit_JcRTSFormInput, [l_groupInterface])),
        set(fld(this, f_itemIndex), l_itemIndex),
        set(fld(this, f_isPrimaryWaypointCreator), l_isPrimaryWaypointCreator),
        set(fld(this, f_rtsFormInputArray), newarr([2], null)),
        set(idx(fld(this, f_rtsFormInputArray), 0), new('JcWaypointRTSFormInput', [fld(this, f_groupInterfaceArray), l_isPrimaryWaypointCreator])),
        set(idx(fld(this, f_rtsFormInputArray), 1), new('JcUnitRTSFormInput', [fld(this, f_groupInterfaceArray)]))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryGameLayerManager, null), not(inst(l_allBinaryGameLayerManager, 'JcAllBinaryGameLayerManager')))]), [ret(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))], []),
        do(sup(this, 'JcRTSFormInput', jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager])),
        local(l_geographicMapCompositeInterface, l_allBinaryGameLayerManager),
        local(l_geographicMapInterface, idx(send(l_geographicMapCompositeInterface, jm_getGeographicMapInterface, []), 0)),
        local(l_size, alen(fld(this, f_rtsFormInputArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(idx(fld(this, f_rtsFormInputArray), l_index), jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager]))])]).

    
jmethod('JcCompositeRTSFormInput', i, jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_point, null), not(inst(l_point, 'JcGPoint')))]), [ret(sup(this, 'JcRTSFormInput', jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point]))], []),
        local(l_scrollSelectionForm, send(l_rtsPlayerLayerInterface, jm_getCurrentScrollSelectionForm, [])),
        local(l_index, send(l_scrollSelectionForm, jm_getSelectedIndexForPoint, [l_point])),
        if(and(send(this, jm_isStickyItemSelected, []), eq(l_associatedRtsLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))), [
            if(cmp(le, send(this, jm_getSelectedStickyItemIndex, []), idx(fld(this, f_itemIndex), 0)), [
                do(send(idx(fld(this, f_rtsFormInputArray), 0), jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point]))], [])], [
            if(cmp(gt, l_index, idx(fld(this, f_itemIndex), 0)), [
            do(send(idx(fld(this, f_rtsFormInputArray), 1), jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point]))], [])])]).

    
jmethod('JcCompositeRTSFormInput', i, jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))], []),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [cat(str(cat(str(cat(str(fld(scall('JcCommonLabels', jm_getInstance, []), f_INDEX_LABEL)), str(l_index))), str(" > "))), str(idx(fld(this, f_itemIndex), 0))), this, fld(l_commonStrings, f_PROCESS)])),
        if(and(send(this, jm_isStickyItemSelected, []), eq(l_associatedRtsLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))), [
            if(cmp(le, send(this, jm_getSelectedStickyItemIndex, []), idx(fld(this, f_itemIndex), 0)), [
                do(send(idx(fld(this, f_rtsFormInputArray), 0), jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))], [])], [
            if(cmp(gt, l_index, idx(fld(this, f_itemIndex), 0)), [
            do(send(idx(fld(this, f_rtsFormInputArray), 1), jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))], [])])]).

    
jmethod('JcCompositeRTSFormInput', i, jm_processSticky, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_point, null), not(inst(l_point, 'JcGPoint')))]), [ret(sup(this, 'JcRTSFormInput', jm_processSticky, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point]))], []),
        ret(send(idx(fld(this, f_rtsFormInputArray), 0), jm_processSticky, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point]))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index],
    [nop,
        if(any([and(ne(l_associatedRtsLayer, null), not(inst(l_associatedRtsLayer, 'JcCollidableDestroyableDamageableLayer'))), and(ne(l_layerManager, null), not(inst(l_layerManager, 'JcAllBinaryLayerManager'))), and(ne(l_item, null), not(inst(l_item, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))], []),
        do(send(idx(fld(this, f_rtsFormInputArray), 0), jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_getSelectedStickyItemIndex, [],
    [nop,
        ret(send(idx(fld(this, f_rtsFormInputArray), 0), jm_getSelectedStickyItemIndex, []))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_isStickyItemSelected, [],
    [nop,
        ret(send(idx(fld(this, f_rtsFormInputArray), 0), jm_isStickyItemSelected, []))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_setStickyItemSelected, [l_stickyItemSelected],
    [nop,
        do(send(idx(fld(this, f_rtsFormInputArray), 0), jm_setStickyItemSelected, [l_stickyItemSelected]))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_getSelectedStickyItem, [],
    [nop,
        ret(send(idx(fld(this, f_rtsFormInputArray), 0), jm_getSelectedStickyItem, []))]).

    
jmethod('JcCompositeRTSFormInput', i, jm_setSelectedStickyItem, [l_selectedStickyItem],
    [nop,
        if(any([and(ne(l_selectedStickyItem, null), not(inst(l_selectedStickyItem, 'JcABCustomItem')))]), [ret(sup(this, 'JcRTSFormInput', jm_setSelectedStickyItem, [l_selectedStickyItem]))], []),
        do(send(idx(fld(this, f_rtsFormInputArray), 0), jm_setSelectedStickyItem, [l_selectedStickyItem]))]).

