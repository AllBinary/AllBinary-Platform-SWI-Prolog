% Generated Code Do Not Modify

jclass('JcUpKeyEventHandlerBase', 'JcBasicEventHandler', [], [f_list = null], ['TOTAL_LISTENERS' = null, 'LISTENER_LABEL' = null], 'org.allbinary.game.input.event', class).

jmethod('JcUpKeyEventHandlerBase', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcUpKeyEventHandlerBase', 'TOTAL_LISTENERS'), " Total PlayerGameInput Listeners: "),
        set(sf('JcUpKeyEventHandlerBase', 'LISTENER_LABEL'), " PlayerGameInput Listener: ")]).

    
jmethod('JcUpKeyEventHandlerBase', s, jnew, [],
    [ret(alloc('JcUpKeyEventHandlerBase', jinit_JcUpKeyEventHandlerBase, [], false))]).

jmethod('JcUpKeyEventHandlerBase', i, jinit_JcUpKeyEventHandlerBase, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_addListener, [l_playerGameInput],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_playerGameInput])), [
            do(send(fld(this, f_list), jm_add, [l_playerGameInput]))], [])]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListenerSingleThreaded, [l_eventListenerInterface]))]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_fireEventForInteger, [l_eventObject],
    [nop,
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_playerGameInput, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_playerGameInput, jm_onUpKeyEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        local(l_index, 0),
        local(l_eventListenerInterface, null),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(this, jm_processForInteger, [l_eventObject, l_eventListenerInterface]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_index, i, 1))])]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_processForInteger, [l_eventObject, l_eventListenerInterface],
    [nop,
        local(l_upKeyEventListenerInterface, l_eventListenerInterface),
        do(send(l_upKeyEventListenerInterface, jm_onUpKeyEvent, [l_eventObject]))]).

    
jmethod('JcUpKeyEventHandlerBase', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcBasicEventHandler', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [sf('JcUpKeyEventHandlerBase', 'TOTAL_LISTENERS')])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_list), jm_size, [])])),
        for([local(l_index, 0)], cmp(lt, l_index, send(fld(this, f_list), jm_size, [])), [do(pre(l_index, i, 1))], [
            try([
                local(l_eventListenerInterface, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_stringBuffer, jm_append, [sf('JcUpKeyEventHandlerBase', 'LISTENER_LABEL')])),
                do(send(l_stringBuffer, jm_append, [send(l_eventListenerInterface, jm_toString, [])]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_TOSTRING), l_e]))])], none)]),
        ret(send(l_stringBuffer, jm_toString, []))]).

