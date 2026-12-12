% Generated Code Do Not Modify

jclass('JcViewPositionEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['SINGLETON' = null], 'org.allbinary.view.event', class).

jmethod('JcViewPositionEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcViewPositionEventHandler', 'SINGLETON'), new('JcViewPositionEventHandler', []))]).

    
jmethod('JcViewPositionEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcViewPositionEventHandler', 'SINGLETON'))]).

    
jmethod('JcViewPositionEventHandler', s, jnew, [],
    [ret(alloc('JcViewPositionEventHandler', jinit_JcViewPositionEventHandler, [], false))]).

jmethod('JcViewPositionEventHandler', i, jinit_JcViewPositionEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcViewPositionEventHandler', i, jm_addListener, [l_layerInterface],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_layerInterface])), [
            do(send(fld(this, f_list), jm_add, [l_layerInterface]))], [])]).

    
jmethod('JcViewPositionEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcViewPositionEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcViewPositionEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_layerInterface, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_layerInterface, jm_onChangeEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcViewPositionEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_viewPositionEventListenerInterface, l_eventListenerInterface),
        do(send(l_viewPositionEventListenerInterface, jm_onChangeEvent, [l_eventObject]))]).

