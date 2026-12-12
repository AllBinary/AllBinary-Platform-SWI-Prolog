% Generated Code Do Not Modify

jclass('JcDisplayChangeEventHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.graphics.displayable.event', class).

jmethod('JcDisplayChangeEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcDisplayChangeEventHandler', 'SINGLETON'), new('JcDisplayChangeEventHandler', []))]).

    
jmethod('JcDisplayChangeEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisplayChangeEventHandler', 'SINGLETON'))]).

    
jmethod('JcDisplayChangeEventHandler', s, jnew, [],
    [ret(alloc('JcDisplayChangeEventHandler', jinit_JcDisplayChangeEventHandler, [], false))]).

jmethod('JcDisplayChangeEventHandler', i, jinit_JcDisplayChangeEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcDisplayChangeEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_displayChangeEventListener, l_eventListenerInterface),
        do(send(l_displayChangeEventListener, jm_onDisplayChangeEvent, [l_eventObject]))]).

