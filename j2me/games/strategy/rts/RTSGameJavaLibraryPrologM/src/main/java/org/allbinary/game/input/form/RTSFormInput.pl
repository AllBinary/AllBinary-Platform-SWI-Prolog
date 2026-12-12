% Generated Code Do Not Modify

jclass('JcRTSFormInput', 'JObject', [], [f_logUtil = null, f_groupCommonFactory = null, f_hashtable = null, f_newUnconstructedRTSLayerInterfaceArray = null, f_groupInterfaceArray = null, f_selectedGeographicCellPosition = null, f_stickyItemSelected = false, f_selectedStickyItemIndex = 0, f_selectedStickyItem = null], [], 'org.allbinary.game.input.form', class).

jmethod('JcRTSFormInput', s, jclinit, [],
    [nop]).

    
jmethod('JcRTSFormInput', s, jnew, [l_groupInterfaceArray],
    [ret(alloc('JcRTSFormInput', jinit_JcRTSFormInput, [l_groupInterfaceArray], false))]).

jmethod('JcRTSFormInput', i, jinit_JcRTSFormInput, [l_groupInterfaceArray],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_groupCommonFactory), scall('JcGroupCommonFactory', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(fld(this, f_newUnconstructedRTSLayerInterfaceArray), newarr([7], null)),
        set(fld(this, f_selectedGeographicCellPosition), sf('JcSimpleGeographicMapCellPositionFactory', 'NULL_GEOGRAPHIC_MAP_CELL_POSITION')),
        set(fld(this, f_selectedStickyItem), scall('JcABCustomItem', jm_getNullInstance, [])),
        local(l_size, alen(fld(this, f_newUnconstructedRTSLayerInterfaceArray))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_newUnconstructedRTSLayerInterfaceArray), l_index), scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))]),
        set(fld(this, f_groupInterfaceArray), l_groupInterfaceArray),
        do(send(fld(this, f_hashtable), jm_put, [fld(scall('JcDirectionFactory', jm_getInstance, []), f_NAME), fld(scall('JcDirectionFactory', jm_getInstance, []), f_DOWN)])),
        if(ne(l_groupInterfaceArray, null), [
            do(send(fld(this, f_hashtable), jm_put, [fld(fld(this, f_groupCommonFactory), f_ID), l_groupInterfaceArray]))], [])]).

    
jmethod('JcRTSFormInput', i, jm_setAllBinaryGameLayerManager, [l_allBinaryGameLayerManager],
    [nop]).

    
jmethod('JcRTSFormInput', i, jm_processAtPoint, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point],
    [nop,
        local(l_index, send(this, jm_getIndexAt, [l_rtsPlayerLayerInterface, l_point])),
        if(cmp(lt, l_index, 0), [
            ret], []),
        local(l_scrollSelectionForm, send(l_rtsPlayerLayerInterface, jm_getCurrentScrollSelectionForm, [])),
        local(l_item, send(l_scrollSelectionForm, jm_get, [l_index])),
        if(eq(l_item, null), [
            ret], []),
        do(send(this, jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index]))]).

    
jmethod('JcRTSFormInput', i, jm_process, [l_layerManager],
    [nop,
        do(send(this, jm_setAllBinaryGameLayerManager, [l_layerManager]))]).

    
jmethod('JcRTSFormInput', i, jm_processGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index],
    [nop]).

    
jmethod('JcRTSFormInput', i, jm_processSticky, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_point],
    [nop,
        local(l_index, send(this, jm_getIndexAt, [l_rtsPlayerLayerInterface, l_point])),
        if(cmp(lt, l_index, 0), [
            ret(false)], []),
        local(l_scrollSelectionForm, send(l_rtsPlayerLayerInterface, jm_getCurrentScrollSelectionForm, [])),
        local(l_item, send(l_scrollSelectionForm, jm_get, [l_index])),
        if(eq(l_item, null), [
            ret(false)], []),
        do(send(this, jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index])),
        ret(true)]).

    
jmethod('JcRTSFormInput', i, jm_processStickyGameSpecific, [l_associatedRtsLayer, l_rtsPlayerLayerInterface, l_layerManager, l_item, l_index],
    [nop]).

    
jmethod('JcRTSFormInput', i, jm_getItemAt, [l_rtsPlayerLayerInterface, l_point],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Point: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_point])]), jm_toString, []), this, "getItemAt"])),
        local(l_scrollSelectionForm, send(l_rtsPlayerLayerInterface, jm_getCurrentScrollSelectionForm, [])),
        ret(send(l_scrollSelectionForm, jm_getSelectedItem, [l_point]))]).

    
jmethod('JcRTSFormInput', i, jm_getIndexAt, [l_rtsPlayerLayerInterface, l_point],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Point: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_point])]), jm_toString, []), this, "getItemAt"])),
        local(l_scrollSelectionForm, send(l_rtsPlayerLayerInterface, jm_getCurrentScrollSelectionForm, [])),
        ret(send(l_scrollSelectionForm, jm_getSelectedIndexForPoint, [l_point]))]).

    
jmethod('JcRTSFormInput', i, jm_getInstance, [l_layerManager, l_aItem, l_geographicMapCellPosition],
    [nop,
        local(l_item, l_aItem),
        local(l_layerInterfaceFactoryInterface, send(l_item, jm_getLayerInterfaceFactoryInterface, [])),
        local(l_cellPoint, send(l_geographicMapCellPosition, jm_getPoint, [])),
        if(ne(l_layerInterfaceFactoryInterface, null), [
            do(send(fld(this, f_hashtable), jm_put, [sf('JcAllBinaryGameLayerManager', 'ID'), l_layerManager])),
            ret(send(l_layerInterfaceFactoryInterface, jm_getNextInstance, [send(this, jm_getHashtable, []), send(l_cellPoint, jm_getX, []), send(l_cellPoint, jm_getY, []), send(l_cellPoint, jm_getZ, [])]))], []),
        ret(scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, []))]).

    
jmethod('JcRTSFormInput', i, jm_getSelectedGeographicCellPosition, [],
    [nop,
        ret(fld(this, f_selectedGeographicCellPosition))]).

    
jmethod('JcRTSFormInput', i, jm_setSelectedGeographicCellPosition, [l_selectedGeographicCellPosition],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Selected GeographicMapCellPosition: "]), jm_append, [send(l_selectedGeographicCellPosition, jm_toString, [])]), jm_toString, []), this, "setSelectedGeographicCellPosition"])),
        set(fld(this, f_selectedGeographicCellPosition), l_selectedGeographicCellPosition)]).

    
jmethod('JcRTSFormInput', i, jm_isStickyItemSelected, [],
    [nop,
        ret(fld(this, f_stickyItemSelected))]).

    
jmethod('JcRTSFormInput', i, jm_setStickyItemSelected, [l_stickyItemSelected],
    [nop,
        set(fld(this, f_stickyItemSelected), l_stickyItemSelected)]).

    
jmethod('JcRTSFormInput', i, jm_getSelectedStickyItem, [],
    [nop,
        ret(fld(this, f_selectedStickyItem))]).

    
jmethod('JcRTSFormInput', i, jm_setSelectedStickyItem, [l_selectedStickyItem],
    [nop,
        set(fld(this, f_selectedStickyItem), l_selectedStickyItem)]).

    
jmethod('JcRTSFormInput', i, jm_getSelectedStickyItemIndex, [],
    [nop,
        ret(fld(this, f_selectedStickyItemIndex))]).

    
jmethod('JcRTSFormInput', i, jm_setSelectedStickyItemIndex, [l_selectedStickyItemIndex],
    [nop,
        set(fld(this, f_selectedStickyItemIndex), l_selectedStickyItemIndex)]).

    
jmethod('JcRTSFormInput', i, jm_getHashtable, [],
    [nop,
        ret(fld(this, f_hashtable))]).

