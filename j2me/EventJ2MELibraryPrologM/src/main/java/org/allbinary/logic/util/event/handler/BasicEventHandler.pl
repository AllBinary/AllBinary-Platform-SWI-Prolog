% Generated Code Do Not Modify

jclass('JcBasicEventHandler', 'JObject', ['JcBasicEventHandlerInterface'], [f_logUtil = null, f_commonStrings = null, f_eventStrings = null, f_eventListenerInterfaceList = null], [], 'org.allbinary.logic.util.event.handler', class).

jmethod('JcBasicEventHandler', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicEventHandler', s, jnew, [],
    [ret(alloc('JcBasicEventHandler', jinit_JcBasicEventHandler, [], false))]).

jmethod('JcBasicEventHandler', i, jinit_JcBasicEventHandler, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_eventStrings), scall('JcEventStrings', jm_getInstance, [])),
        set(fld(this, f_eventListenerInterfaceList), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicEventHandler', i, jm_removeAllListeners, [],
    [nop,
        set(fld(this, f_eventListenerInterfaceList), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicEventHandler', i, jm_addListeners, [l_vector],
    [nop,
        local(l_eventListenerInterface, null),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_eventListenerInterface, send(l_vector, jm_get, [l_index])),
            do(send(this, jm_addListenerInterface, [l_eventListenerInterface]))])]).

    
jmethod('JcBasicEventHandler', i, jm_removeListeners, [l_vector],
    [nop,
        local(l_eventListenerInterface, null),
        local(l_size, send(l_vector, jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(l_eventListenerInterface, send(l_vector, jm_get, [l_index])),
            do(send(this, jm_removeListener, [l_eventListenerInterface]))])]).

    
jmethod('JcBasicEventHandler', i, jm_addListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        if(not(send(fld(this, f_eventListenerInterfaceList), jm_contains, [l_eventListenerInterface])), [
            do(send(fld(this, f_eventListenerInterfaceList), jm_add, [l_eventListenerInterface]))], [])]).

    
jmethod('JcBasicEventHandler', i, jm_addListenerInterface, [l_eventListenerInterface],
    [nop,
        if(not(send(fld(this, f_eventListenerInterfaceList), jm_contains, [l_eventListenerInterface])), [
            do(send(fld(this, f_eventListenerInterfaceList), jm_add, [l_eventListenerInterface]))], [])]).

    
jmethod('JcBasicEventHandler', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_eventListenerInterfaceList), jm_remove, [l_eventListenerInterface]))]).

    
jmethod('JcBasicEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_eventListenerInterfaceList), jm_remove, [l_eventListenerInterface]))]).

    
jmethod('JcBasicEventHandler', i, jm_fireEvent, [l_eventObject],
    [nop,
        local(l_eventListenerInterface, null),
        local(l_index, 0),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(this, jm_process, [l_eventObject, l_eventListenerInterface]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_eventStrings), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_index, i, 1))])]).

    
jmethod('JcBasicEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        do(send(l_eventListenerInterface, jm_onEvent, [l_eventObject]))]).

    
jmethod('JcBasicEventHandler', i, jm_getEventListenerInterfaceListP, [],
    [nop,
        ret(fld(this, f_eventListenerInterfaceList))]).

    
jmethod('JcBasicEventHandler', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(fld(this, f_eventStrings), f_TOTAL_LISTENERS)])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_eventListenerInterfaceList), jm_size, [])])),
        local(l_eventListenerInterface, null),
        local(l_index, 0),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, send(fld(this, f_eventListenerInterfaceList), jm_get, [l_index])),
                do(send(l_stringBuffer, jm_append, [fld(fld(this, f_eventStrings), f_LISTENER_LABEL)])),
                do(send(l_stringBuffer, jm_append, [send(l_eventListenerInterface, jm_toString, [])]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_TOSTRING), l_e]))])], none),
            do(pre(l_index, i, 1))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

