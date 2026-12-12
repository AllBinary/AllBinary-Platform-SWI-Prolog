% Generated Code Do Not Modify

jclass('JcGameNotificationEventHandler', 'JcBasicEventHandler', [], [f_enabled = false], ['instance' = null], 'org.allbinary.game.layer.hud.event', class).

jmethod('JcGameNotificationEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcGameNotificationEventHandler', 'instance'), new('JcGameNotificationEventHandler', []))]).

    
jmethod('JcGameNotificationEventHandler', s, jnew, [],
    [ret(alloc('JcGameNotificationEventHandler', jinit_JcGameNotificationEventHandler, [], false))]).

jmethod('JcGameNotificationEventHandler', i, jinit_JcGameNotificationEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_enabled), true)]).

    
jmethod('JcGameNotificationEventHandler', i, jm_removeAllListeners, [],
    [nop,
        local(l_eventListenerInterface, sf('JcNullEventListener', 'NULL_EVENT_LISTENER')),
        local(l_list, fld(this, f_eventListenerInterfaceList)),
        if(cmp(gt, send(l_list, jm_size, []), 0), [
            set(l_eventListenerInterface, idx(fld(l_list, f_objectArray), 0))], []),
        do(sup(this, 'JcBasicEventHandler', jm_removeAllListeners, [])),
        if(ne(l_eventListenerInterface, sf('JcNullEventListener', 'NULL_EVENT_LISTENER')), [
            do(send(this, jm_addListenerInterface, [l_eventListenerInterface]))], [])]).

    
jmethod('JcGameNotificationEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameNotificationEventHandler', 'instance'))]).

    
jmethod('JcGameNotificationEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        if(not(fld(this, f_enabled)), [
            ret], []),
        local(l_gameNotificationListenerInterface, l_eventListenerInterface),
        do(send(l_gameNotificationListenerInterface, jm_onGameNotificationEvent, [l_eventObject]))]).

