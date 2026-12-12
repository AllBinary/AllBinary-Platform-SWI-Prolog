% Generated Code Do Not Modify

jclass('JcBoundsChangeEventHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.bounds.event', class).

jmethod('JcBoundsChangeEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcBoundsChangeEventHandler', 'SINGLETON'), new('JcBoundsChangeEventHandler', []))]).

    
jmethod('JcBoundsChangeEventHandler', s, jnew, [],
    [ret(alloc('JcBoundsChangeEventHandler', jinit_JcBoundsChangeEventHandler, [], false))]).

jmethod('JcBoundsChangeEventHandler', i, jinit_JcBoundsChangeEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcBoundsChangeEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBoundsChangeEventHandler', 'SINGLETON'))]).

    
jmethod('JcBoundsChangeEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_boundsChangeEventListener, l_eventListenerInterface),
        do(send(l_boundsChangeEventListener, jm_onBoundsChangeEvent, [l_eventObject]))]).

