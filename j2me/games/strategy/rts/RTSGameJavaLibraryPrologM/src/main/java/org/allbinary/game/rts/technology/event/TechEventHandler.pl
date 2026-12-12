% Generated Code Do Not Modify

jclass('JcTechEventHandler', 'JcBasicEventHandler', [], [], ['eventHandler' = null], 'org.allbinary.game.rts.technology.event', class).

jmethod('JcTechEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcTechEventHandler', 'eventHandler'), new('JcTechEventHandler', []))]).

    
jmethod('JcTechEventHandler', s, jnew, [],
    [ret(alloc('JcTechEventHandler', jinit_JcTechEventHandler, [], false))]).

jmethod('JcTechEventHandler', i, jinit_JcTechEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcTechEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTechEventHandler', 'eventHandler'))]).

    
jmethod('JcTechEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_techEventListenerInterface, l_eventListenerInterface),
        do(send(l_techEventListenerInterface, jm_onTechEvent, [l_eventObject]))]).

