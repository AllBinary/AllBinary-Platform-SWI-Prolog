% Generated Code Do Not Modify

jclass('JcLayerManagerEventHandler', 'JcBasicEventHandler', [], [f_list = null, f_CREATE = null, f_DELETE = null], ['instance' = null], 'org.allbinary.layer.event', class).

jmethod('JcLayerManagerEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcLayerManagerEventHandler', 'instance'), new('JcLayerManagerEventHandler', []))]).

    
jmethod('JcLayerManagerEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLayerManagerEventHandler', 'instance'))]).

    
jmethod('JcLayerManagerEventHandler', s, jnew, [],
    [ret(alloc('JcLayerManagerEventHandler', jinit_JcLayerManagerEventHandler, [], false))]).

jmethod('JcLayerManagerEventHandler', i, jinit_JcLayerManagerEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        set(fld(this, f_CREATE), "Create"),
        set(fld(this, f_DELETE), "Delete")]).

    
jmethod('JcLayerManagerEventHandler', i, jm_addListener, [l_layerManagerEventListener],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_layerManagerEventListener])), [
            do(send(fld(this, f_list), jm_add, [l_layerManagerEventListener]))], [])]).

    
jmethod('JcLayerManagerEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcLayerManagerEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcLayerManagerEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_layerManagerEventListener, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_layerManagerEventListener, jm_onCreateLayerManagerEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcLayerManagerEventHandler', i, jm_fireDeleteEvent, [l_eventObject],
    [nop,
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_layerManagerEventListener, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_layerManagerEventListener, jm_onDeleteLayerManagerEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        local(l_eventListenerInterfaceList, fld(this, f_eventListenerInterfaceList)),
        local(l_eventListenerInterface, null),
        local(l_layerManagerEventListenerInterface, null),
        local(l_listenerIndex, 0),
        while(cmp(lt, l_listenerIndex, send(l_eventListenerInterfaceList, jm_size, [])), [
            try([
                set(l_eventListenerInterface, idx(fld(l_eventListenerInterfaceList, f_objectArray), l_listenerIndex)),
                set(l_layerManagerEventListenerInterface, l_eventListenerInterface),
                do(send(l_layerManagerEventListenerInterface, jm_onDeleteLayerManagerEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_listenerIndex, i, 1))])]).

    
jmethod('JcLayerManagerEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_layerManagerEventListenerInterface, l_eventListenerInterface),
        do(send(l_layerManagerEventListenerInterface, jm_onCreateLayerManagerEvent, [l_eventObject]))]).

