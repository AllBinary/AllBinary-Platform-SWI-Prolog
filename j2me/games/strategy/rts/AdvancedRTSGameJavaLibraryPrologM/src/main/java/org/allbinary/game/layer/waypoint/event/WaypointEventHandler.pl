% Generated Code Do Not Modify

jclass('JcWaypointEventHandler', 'JcBasicEventHandler', [], [], [], 'org.allbinary.game.layer.waypoint.event', class).

jmethod('JcWaypointEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcWaypointEventHandler', s, jnew, [],
    [ret(alloc('JcWaypointEventHandler', jinit_JcWaypointEventHandler, [], false))]).

jmethod('JcWaypointEventHandler', i, jinit_JcWaypointEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcWaypointEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_waypointEventListenerInterface, l_eventListenerInterface),
        do(send(l_waypointEventListenerInterface, jm_onWaypointEvent, [l_eventObject]))]).

