% Generated Code Do Not Modify

jclass('JcDestroyedLayerProcessor', 'JcBasicLayerProcessor', [], [], ['DESTROYED_LAYER_PROCESSOR' = null], 'org.allbinary.game.combat.destroy', class).

jmethod('JcDestroyedLayerProcessor', s, jclinit, [],
    [nop,
        do(scall('JcBasicLayerProcessor', jclinit, [])),
        set(sf('JcDestroyedLayerProcessor', 'DESTROYED_LAYER_PROCESSOR'), sf('JcBasicLayerProcessor', 'NULL_LAYER_PROCESSOR'))]).

    
jmethod('JcDestroyedLayerProcessor', s, jnew, [],
    [ret(alloc('JcDestroyedLayerProcessor', jinit_JcDestroyedLayerProcessor, [], false))]).

jmethod('JcDestroyedLayerProcessor', i, jinit_JcDestroyedLayerProcessor, [],
    [nop,
        do(nv(this, 'JcBasicLayerProcessor', jinit_JcBasicLayerProcessor, []))]).

    
jmethod('JcDestroyedLayerProcessor', s, jm_init, [],
    [nop,
        set(sf('JcDestroyedLayerProcessor', 'DESTROYED_LAYER_PROCESSOR'), new('JcDestroyedLayerProcessor', []))]).

    
jmethod('JcDestroyedLayerProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDestroyedLayerProcessor', 'DESTROYED_LAYER_PROCESSOR'))]).

    
jmethod('JcDestroyedLayerProcessor', i, jm_process, [l_allBinaryLayerManager],
    [nop,
        if(any([and(ne(l_allBinaryLayerManager, null), not(inst(l_allBinaryLayerManager, 'JcAllBinaryLayerManager')))]), [ret(sup(this, 'JcBasicLayerProcessor', jm_process, [l_allBinaryLayerManager]))], []),
        local(l_list, send(this, jm_getList, [])),
        local(l_size, send(l_list, jm_size, [])),
        local(l_destroyedEventHandler, scall('JcDestroyedEventHandler', jm_getInstance, [])),
        local(l_destroyEventCircularStaticPool, scall('JcDestroyEventCircularStaticPool', jm_getInstance, [])),
        local(l_destroyedEvent, null),
        local(l_layerInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_layerInterfaceCanBeNull, idx(fld(l_list, f_objectArray), l_index)),
            if(ne(l_layerInterfaceCanBeNull, null), [
                set(l_layerInterface, l_layerInterfaceCanBeNull),
                do(send(l_allBinaryLayerManager, jm_remove, [l_layerInterface])),
                set(l_destroyedEvent, send(l_destroyEventCircularStaticPool, jm_getInstanceForLayer, [l_layerInterface])),
                do(send(l_destroyedEventHandler, jm_fireEvent, [l_destroyedEvent]))], [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, []))])]),
        do(send(l_list, jm_clear, []))]).

