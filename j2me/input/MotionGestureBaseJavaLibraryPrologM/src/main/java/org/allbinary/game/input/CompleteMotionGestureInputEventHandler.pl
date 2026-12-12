% Generated Code Do Not Modify

jclass('JcCompleteMotionGestureInputEventHandler', 'JcBasicEventHandler', [], [f_list = null], ['SINGLETON' = null], 'org.allbinary.game.input', class).

jmethod('JcCompleteMotionGestureInputEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcCompleteMotionGestureInputEventHandler', 'SINGLETON'), new('JcCompleteMotionGestureInputEventHandler', []))]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCompleteMotionGestureInputEventHandler', 'SINGLETON'))]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', s, jnew, [],
    [ret(alloc('JcCompleteMotionGestureInputEventHandler', jinit_JcCompleteMotionGestureInputEventHandler, [], false))]).

jmethod('JcCompleteMotionGestureInputEventHandler', i, jinit_JcCompleteMotionGestureInputEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', i, jm_addListener, [l_completeMotionGestureInputEventListener],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_completeMotionGestureInputEventListener])), [
            do(send(fld(this, f_list), jm_add, [l_completeMotionGestureInputEventListener]))], [])]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_completeMotionGestureInputEventListener, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_completeMotionGestureInputEventListener, jm_onCompleteMotionGestureInputEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcCompleteMotionGestureInputEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_completeMotionGestureInputEventListenerInterface, l_eventListenerInterface),
        do(send(l_completeMotionGestureInputEventListenerInterface, jm_onCompleteMotionGestureInputEvent, [l_eventObject]))]).

