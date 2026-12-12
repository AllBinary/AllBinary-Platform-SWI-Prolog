% Generated Code Do Not Modify

jclass('JcDemoGameMidletEventHandler', 'JcBasicEventHandler', [], [], ['gameKeyEventHandler' = null], 'org.allbinary.game.midlet', class).

jmethod('JcDemoGameMidletEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcDemoGameMidletEventHandler', 'gameKeyEventHandler'), new('JcDemoGameMidletEventHandler', []))]).

    
jmethod('JcDemoGameMidletEventHandler', s, jnew, [],
    [ret(alloc('JcDemoGameMidletEventHandler', jinit_JcDemoGameMidletEventHandler, [], false))]).

jmethod('JcDemoGameMidletEventHandler', i, jinit_JcDemoGameMidletEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcDemoGameMidletEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDemoGameMidletEventHandler', 'gameKeyEventHandler'))]).

    
jmethod('JcDemoGameMidletEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_demoGameMidletEventListener, l_eventListenerInterface),
        do(send(l_demoGameMidletEventListener, jm_onDemoGameMidletEvent, [l_eventObject]))]).

