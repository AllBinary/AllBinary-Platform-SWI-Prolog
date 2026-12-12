% Generated Code Do Not Modify

jclass('JcGameMidletEventHandler', 'JcBasicEventHandler', [], [], ['gameKeyEventHandler' = null], 'org.allbinary.game.midlet', class).

jmethod('JcGameMidletEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcGameMidletEventHandler', 'gameKeyEventHandler'), new('JcGameMidletEventHandler', []))]).

    
jmethod('JcGameMidletEventHandler', s, jnew, [],
    [ret(alloc('JcGameMidletEventHandler', jinit_JcGameMidletEventHandler, [], false))]).

jmethod('JcGameMidletEventHandler', i, jinit_JcGameMidletEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcGameMidletEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameMidletEventHandler', 'gameKeyEventHandler'))]).

    
jmethod('JcGameMidletEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_gameMidletEventListener, l_eventListenerInterface),
        do(send(l_gameMidletEventListener, jm_onGameEnd, [l_eventObject]))]).

