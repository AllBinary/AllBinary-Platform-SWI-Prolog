% Generated Code Do Not Modify

jclass('JcBasicEventHandler', 'JObject', ['JcBasicEventHandlerInterface'], [f_logUtil = null, f_eventListenerInterfaceList = null], ['PERFORMANCE_MESSAGE' = null], 'org.allbinary.logic.util.event.handler', class).

jmethod('JcBasicEventHandler', s, jclinit, [],
    [nop,
        set(sf('JcBasicEventHandler', 'PERFORMANCE_MESSAGE'), "Use Custom onEvent Methods for needed optimization")]).

    
jmethod('JcBasicEventHandler', s, jnew, [],
    [ret(alloc('JcBasicEventHandler', jinit_JcBasicEventHandler, [], false))]).

jmethod('JcBasicEventHandler', i, jinit_JcBasicEventHandler, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_eventListenerInterfaceList), new('JcBasicArrayListD', []))]).

    
jmethod('JcBasicEventHandler', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        local(l_LISTENER, " Listener: "),
        do(send(l_stringBuffer, jm_append, ["Total Listeners: "])),
        do(send(l_stringBuffer, jm_appendint, [send(fld(this, f_eventListenerInterfaceList), jm_size, [])])),
        local(l_eventListenerInterface, null),
        local(l_index, 0),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, idx(fld(fld(this, f_eventListenerInterfaceList), f_objectArray), l_index)),
                do(send(l_stringBuffer, jm_append, [l_LISTENER])),
                do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_eventListenerInterface])]))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_TOSTRING), l_e]))])], none),
            do(pre(l_index, i, 1))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcBasicEventHandler', i, jm_removeAllListeners, [],
    [nop,
        set(fld(this, f_eventListenerInterfaceList), new('JcBasicArrayListD', []))]).

    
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
        local(l_index, 0),
        local(l_eventListenerInterface, null),
        while(cmp(lt, l_index, send(fld(this, f_eventListenerInterfaceList), jm_size, [])), [
            try([
                set(l_eventListenerInterface, idx(fld(fld(this, f_eventListenerInterfaceList), f_objectArray), l_index)),
                do(send(this, jm_process, [l_eventObject, l_eventListenerInterface]))], [c(['JcException'], l_e, [
                local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
                do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(scall('JcEventStrings', jm_getInstance, []), f_FIRE_EVENT), l_e]))])], none),
            do(pre(l_index, i, 1))])]).

    
jmethod('JcBasicEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        do(send(l_eventListenerInterface, jm_onEvent, [l_eventObject]))]).

    
jmethod('JcBasicEventHandler', i, jm_getEventListenerInterfaceListP, [],
    [nop,
        ret(fld(this, f_eventListenerInterfaceList))]).

