% Generated Code Do Not Modify

jclass('JcDownKeyEventHandlerBase', 'JcBasicEventHandler', [], [f_list = null], ['TOTAL_LISTENERS' = null, 'LISTENER_LABEL' = null], 'org.allbinary.game.input.event', class).

jmethod('JcDownKeyEventHandlerBase', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcDownKeyEventHandlerBase', 'TOTAL_LISTENERS'), " Total PlayerGameInput Listeners: "),
        set(sf('JcDownKeyEventHandlerBase', 'LISTENER_LABEL'), " PlayerGameInput Listener: ")]).

    
jmethod('JcDownKeyEventHandlerBase', s, jnew, [],
    [ret(alloc('JcDownKeyEventHandlerBase', jinit_JcDownKeyEventHandlerBase, [], false))]).

jmethod('JcDownKeyEventHandlerBase', i, jinit_JcDownKeyEventHandlerBase, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_addListener, [l_playerGameInput],
    [nop,
        if(not(send(fld(this, f_list), jm_contains, [l_playerGameInput])), [
            do(send(fld(this, f_list), jm_add, [l_playerGameInput]))], [])]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_list), jm_clear, [])),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, []))]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListenerSingleThreaded, [l_eventListenerInterface]))]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_list), jm_remove, [l_eventListenerInterface])),
        do(sup(this, 'JcBasicEventHandler', jm_removeListener, [l_eventListenerInterface]))]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_fireEventI, [l_eventObject],
    [nop,
        for([local(l_index, send(fld(this, f_list), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_playerGameInput, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_playerGameInput, jm_onDownKey, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        local(l_index, 0),
        local(l_eventListenerInterface, null),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(this, jm_processI, [l_eventObject, l_eventListenerInterface]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_index, i, 1))])]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_fireEventForGameKeyEvent, [l_eventObject],
    [nop,
        local(l_size, send(fld(this, f_list), jm_size, [])),
        for([local(l_index, l_size)], cmp(ge, pre(l_index, i, -1), 0), [], [
            try([
                local(l_playerGameInput, idx(fld(fld(this, f_list), f_objectArray), l_index)),
                do(send(l_playerGameInput, jm_onDownKeyEvent, [l_eventObject]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none)]),
        local(l_index, 0),
        local(l_eventListenerInterface, null),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(this, jm_processEvent, [l_eventObject, l_eventListenerInterface]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_index, i, 1))])]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_processI, [l_eventObject, l_eventListenerInterface],
    [nop,
        local(l_downKeyEventListenerInterface, l_eventListenerInterface),
        do(send(l_downKeyEventListenerInterface, jm_onDownKey, [l_eventObject]))]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_processEvent, [l_eventObject, l_eventListenerInterface],
    [nop,
        local(l_downKeyEventListenerInterface, l_eventListenerInterface),
        do(send(l_downKeyEventListenerInterface, jm_onDownKeyEvent, [l_eventObject]))]).

    
jmethod('JcDownKeyEventHandlerBase', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcBasicEventHandler', jm_toString, [])])),
        do(send(l_stringBuffer, jm_append, [sf('JcDownKeyEventHandlerBase', 'TOTAL_LISTENERS')])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_list), jm_size, [])])),
        local(l_eventListenerInterface, null),
        for([local(l_index, 0)], cmp(lt, l_index, send(fld(this, f_list), jm_size, [])), [do(pre(l_index, i, 1))], [
            try([
                set(l_eventListenerInterface, send(fld(this, f_list), jm_get, [l_index])),
                do(send(l_stringBuffer, jm_append, [sf('JcDownKeyEventHandlerBase', 'LISTENER_LABEL')])),
                do(send(l_stringBuffer, jm_append, [send(l_eventListenerInterface, jm_toString, [])]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_TOSTRING), l_e]))])], none)]),
        ret(send(l_stringBuffer, jm_toString, []))]).

