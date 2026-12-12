% Generated Code Do Not Modify

jclass('JcGameFeatureEventHandler', 'JcBasicEventHandler', [], [], ['gameKeyEventHandler' = null], 'org.allbinary.game.configuration.event', class).

jmethod('JcGameFeatureEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcGameFeatureEventHandler', 'gameKeyEventHandler'), new('JcGameFeatureEventHandler', []))]).

    
jmethod('JcGameFeatureEventHandler', s, jnew, [],
    [ret(alloc('JcGameFeatureEventHandler', jinit_JcGameFeatureEventHandler, [], false))]).

jmethod('JcGameFeatureEventHandler', i, jinit_JcGameFeatureEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcGameFeatureEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameFeatureEventHandler', 'gameKeyEventHandler'))]).

    
jmethod('JcGameFeatureEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_gameFeatureListenerInterface, l_eventListenerInterface),
        do(send(l_gameFeatureListenerInterface, jm_onGameFeatureChange, [l_eventObject]))]).

