% Generated Code Do Not Modify

jclass('JcRawKeyEventHandler', 'JObject', [], [f_logUtil = null, f_eventListenerInterfaceList = null], ['instance' = null, 'TOTAL_LISTENERS' = null, 'LISTENER_LABEL' = null], 'org.allbinary.game.input.event', class).

jmethod('JcRawKeyEventHandler', s, jclinit, [],
    [nop,
        set(sf('JcRawKeyEventHandler', 'instance'), new('JcRawKeyEventHandler', [])),
        set(sf('JcRawKeyEventHandler', 'TOTAL_LISTENERS'), "Total Listeners: "),
        set(sf('JcRawKeyEventHandler', 'LISTENER_LABEL'), " Listener: ")]).

    
jmethod('JcRawKeyEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRawKeyEventHandler', 'instance'))]).

    
jmethod('JcRawKeyEventHandler', s, jnew, [],
    [ret(alloc('JcRawKeyEventHandler', jinit_JcRawKeyEventHandler, [], false))]).

jmethod('JcRawKeyEventHandler', i, jinit_JcRawKeyEventHandler, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_eventListenerInterfaceList), new('JcBasicArrayListD', []))]).

    
jmethod('JcRawKeyEventHandler', i, jm_removeAllListeners, [],
    [nop,
        set(fld(this, f_eventListenerInterfaceList), new('JcBasicArrayListD', []))]).

    
jmethod('JcRawKeyEventHandler', i, jm_addListeners, [l_vector],
    [nop,
        local(l_eventListenerInterface, null),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_eventListenerInterface, send(l_vector, jm_get, [l_index])),
            do(send(this, jm_addListener, [l_eventListenerInterface]))])]).

    
jmethod('JcRawKeyEventHandler', i, jm_addListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        if(not(send(fld(this, f_eventListenerInterfaceList), jm_contains, [l_eventListenerInterface])), [
            do(send(fld(this, f_eventListenerInterfaceList), jm_add, [l_eventListenerInterface]))], [])]).

    
jmethod('JcRawKeyEventHandler', i, jm_addListener, [l_eventListenerInterface],
    [nop,
        if(not(send(fld(this, f_eventListenerInterfaceList), jm_contains, [l_eventListenerInterface])), [
            do(send(fld(this, f_eventListenerInterfaceList), jm_add, [l_eventListenerInterface]))], [])]).

    
jmethod('JcRawKeyEventHandler', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_eventListenerInterfaceList), jm_remove, [l_eventListenerInterface]))]).

    
jmethod('JcRawKeyEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_eventListenerInterfaceList), jm_remove, [l_eventListenerInterface]))]).

    
jmethod('JcRawKeyEventHandler', i, jm_fireEvent, [l_keyCode, l_deviceId, l_repeated],
    [nop,
        local(l_eventListenerInterface, null),
        local(l_index, 0),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(this, jm_process, [l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface]))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_index, i, 1))])]).

    
jmethod('JcRawKeyEventHandler', i, jm_process, [l_keyCode, l_deviceId, l_repeated, l_eventListenerInterface],
    [nop,
        do(send(l_eventListenerInterface, jm_onEventRaw, [l_keyCode, l_deviceId, l_repeated]))]).

    
jmethod('JcRawKeyEventHandler', i, jm_getEventListenerInterfaceListP, [],
    [nop,
        ret(fld(this, f_eventListenerInterfaceList))]).

    
jmethod('JcRawKeyEventHandler', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [sf('JcRawKeyEventHandler', 'TOTAL_LISTENERS')])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_eventListenerInterfaceList), jm_size, [])])),
        local(l_eventListenerInterface, null),
        local(l_index, 0),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(l_stringBuffer, jm_append, [sf('JcRawKeyEventHandler', 'LISTENER_LABEL')])),
                do(send(l_stringBuffer, jm_append, [send(l_eventListenerInterface, jm_toString, [])]))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_TOSTRING), l_e]))])], none),
            do(pre(l_index, i, 1))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

