% Generated Code Do Not Modify

jclass('JcScrollMapEventHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.layer.event', class).

jmethod('JcScrollMapEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcScrollMapEventHandler', 'SINGLETON'), new('JcScrollMapEventHandler', []))]).

    
jmethod('JcScrollMapEventHandler', s, jnew, [],
    [ret(alloc('JcScrollMapEventHandler', jinit_JcScrollMapEventHandler, [], false))]).

jmethod('JcScrollMapEventHandler', i, jinit_JcScrollMapEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcScrollMapEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScrollMapEventHandler', 'SINGLETON'))]).

    
jmethod('JcScrollMapEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_scrollMapEventListenerInterface, l_eventListenerInterface),
        do(send(l_scrollMapEventListenerInterface, jm_onMoveEvent, [l_eventObject]))]).

