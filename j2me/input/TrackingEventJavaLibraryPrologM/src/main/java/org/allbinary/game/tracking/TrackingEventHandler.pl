% Generated Code Do Not Modify

jclass('JcTrackingEventHandler', 'JcBasicEventHandler', [], [], ['instance' = null], 'org.allbinary.game.tracking', class).

jmethod('JcTrackingEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcTrackingEventHandler', 'instance'), new('JcTrackingEventHandler', []))]).

    
jmethod('JcTrackingEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTrackingEventHandler', 'instance'))]).

    
jmethod('JcTrackingEventHandler', s, jnew, [],
    [ret(alloc('JcTrackingEventHandler', jinit_JcTrackingEventHandler, [], false))]).

jmethod('JcTrackingEventHandler', i, jinit_JcTrackingEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcTrackingEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_trackingEventListenerInterface, l_eventListenerInterface),
        do(send(l_trackingEventListenerInterface, jm_onMovement, [l_eventObject]))]).

