% Generated Code Do Not Modify

jclass('JcLastDisplayChangeEventHandler', 'JcBasicEventHandler', [], [], ['SINGLETON' = null], 'org.allbinary.graphics.displayable.event', class).

jmethod('JcLastDisplayChangeEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcLastDisplayChangeEventHandler', 'SINGLETON'), new('JcLastDisplayChangeEventHandler', []))]).

    
jmethod('JcLastDisplayChangeEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLastDisplayChangeEventHandler', 'SINGLETON'))]).

    
jmethod('JcLastDisplayChangeEventHandler', s, jnew, [],
    [ret(alloc('JcLastDisplayChangeEventHandler', jinit_JcLastDisplayChangeEventHandler, [], false))]).

jmethod('JcLastDisplayChangeEventHandler', i, jinit_JcLastDisplayChangeEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcLastDisplayChangeEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_displayChangeEventListener, l_eventListenerInterface),
        do(send(l_displayChangeEventListener, jm_onDisplayChangeEvent, [l_eventObject]))]).

