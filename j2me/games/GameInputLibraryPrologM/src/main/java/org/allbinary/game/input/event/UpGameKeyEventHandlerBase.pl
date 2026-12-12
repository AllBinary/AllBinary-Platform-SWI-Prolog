% Generated Code Do Not Modify

jclass('JcUpGameKeyEventHandlerBase', 'JcBasicEventHandler', [], [f_list = null], ['TOTAL_LISTENERS' = null, 'LISTENER_LABEL' = null], 'org.allbinary.game.input.event', class).

jmethod('JcUpGameKeyEventHandlerBase', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcUpGameKeyEventHandlerBase', 'TOTAL_LISTENERS'), " Total PlayerGameInput Listeners: "),
        set(sf('JcUpGameKeyEventHandlerBase', 'LISTENER_LABEL'), " PlayerGameInput Listener: ")]).

    
jmethod('JcUpGameKeyEventHandlerBase', s, jnew, [],
    [ret(alloc('JcUpGameKeyEventHandlerBase', jinit_JcUpGameKeyEventHandlerBase, [], false))]).

jmethod('JcUpGameKeyEventHandlerBase', i, jinit_JcUpGameKeyEventHandlerBase, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_addListener, [l_playerGameInput],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_playerGameInput])), [
            do(send(fld(this, f_list), jm_add, [l_playerGameInput]))], [])]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListenerSingleThreaded, [l_eventListenerInterface]))]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_fireEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))], []),
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_playerGameInput, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_playerGameInput, jm_onUpGameKeyEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        do(sup(this, 'JcBasicEventHandler', jm_fireEvent, [l_eventObject]))]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_upGameKeyEventListenerInterface, l_eventListenerInterface),
        do(send(l_upGameKeyEventListenerInterface, jm_onUpGameKeyEvent, [l_eventObject]))]).

    
jmethod('JcUpGameKeyEventHandlerBase', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_size, send(fld(this, f_list), jm_size, [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcBasicEventHandler', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [sf('JcUpGameKeyEventHandlerBase', 'TOTAL_LISTENERS')])),
        do(send(l_stringBuffer, jm_appendint, [l_size])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            try([
                local(l_eventListenerInterface, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_stringBuffer, jm_append, [sf('JcUpGameKeyEventHandlerBase', 'LISTENER_LABEL')])),
                do(send(l_stringBuffer, jm_append, [send(l_eventListenerInterface, jm_toString, [])]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_TOSTRING), l_e]))])], none)]),
        ret(send(l_stringBuffer, jm_toString, []))]).

