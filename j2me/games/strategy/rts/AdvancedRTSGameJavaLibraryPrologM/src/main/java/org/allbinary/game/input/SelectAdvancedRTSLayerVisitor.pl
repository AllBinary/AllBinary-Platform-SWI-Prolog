% Generated Code Do Not Modify

jclass('JcSelectAdvancedRTSLayerVisitor', 'JcVisitor', [], [f_selectedRTSLayersPlayerGameInput = null], [], 'org.allbinary.game.input', class).

jmethod('JcSelectAdvancedRTSLayerVisitor', s, jclinit, [],
    [nop,
        do(scall('JcVisitor', jclinit, []))]).

    
jmethod('JcSelectAdvancedRTSLayerVisitor', s, jnew, [l_selectedRTSLayersPlayerGameInput],
    [ret(alloc('JcSelectAdvancedRTSLayerVisitor', jinit_JcSelectAdvancedRTSLayerVisitor, [l_selectedRTSLayersPlayerGameInput], false))]).

jmethod('JcSelectAdvancedRTSLayerVisitor', i, jinit_JcSelectAdvancedRTSLayerVisitor, [l_selectedRTSLayersPlayerGameInput],
    [nop,
        do(nv(this, 'JcVisitor', jinit_JcVisitor, [])),
        set(fld(this, f_selectedRTSLayersPlayerGameInput), l_selectedRTSLayersPlayerGameInput)]).

    
jmethod('JcSelectAdvancedRTSLayerVisitor', i, jm_visit, [l_anyType],
    [nop,
        local(l_selectedLayer, l_anyType),
        if(and(ne(l_selectedLayer, scall('JcCollidableDestroyableDamageableLayer', jm_getNullInstance, [])), eq(send(l_selectedLayer, jm_getType, []), scall('JcBuildingLayer', jm_getStaticType, []))), [
            local(l_rtsGameLayer, l_selectedLayer),
            local(l_assignWaypointsUtil, scall('JcAssignWaypointsUtil', jm_getInstance, [])),
            local(l_list, send(fld(this, f_selectedRTSLayersPlayerGameInput), jm_getSelectedBasicArrayList, [])),
            local(l_currentRTSLayer, null),
            local(l_unitLayer, null),
            for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
                set(l_currentRTSLayer, send(l_list, jm_get, [l_index])),
                if(eq(send(l_currentRTSLayer, jm_getType, []), scall('JcUnitLayer', jm_getStaticType, [])), [
                    set(l_unitLayer, l_currentRTSLayer),
                    do(send(l_unitLayer, jm_setParentLayer, [l_rtsGameLayer])),
                    do(send(l_assignWaypointsUtil, jm_set, [l_unitLayer, l_rtsGameLayer]))], [])])], []),
        ret(fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

