% Generated Code Do Not Modify

jclass('JcGameInitializedEventHandler', 'JcBasicEventHandler', [], [], ['gameKeyEventHandler' = null], 'org.allbinary.game.configuration.event', class).

jmethod('JcGameInitializedEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcGameInitializedEventHandler', 'gameKeyEventHandler'), new('JcGameInitializedEventHandler', []))]).

    
jmethod('JcGameInitializedEventHandler', s, jnew, [],
    [ret(alloc('JcGameInitializedEventHandler', jinit_JcGameInitializedEventHandler, [], false))]).

jmethod('JcGameInitializedEventHandler', i, jinit_JcGameInitializedEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcGameInitializedEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInitializedEventHandler', 'gameKeyEventHandler'))]).

    
jmethod('JcGameInitializedEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_gameInitializedListenerInterface, l_eventListenerInterface),
        do(send(l_gameInitializedListenerInterface, jm_onGameInitialized, [l_eventObject]))]).

