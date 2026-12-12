% Generated Code Do Not Modify

jclass('JcInputMappingEventHandler', 'JcBasicEventHandler', [], [], ['gameKeyEventHandler' = null], 'org.allbinary.game.input.mapping.event', class).

jmethod('JcInputMappingEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcInputMappingEventHandler', 'gameKeyEventHandler'), new('JcInputMappingEventHandler', []))]).

    
jmethod('JcInputMappingEventHandler', s, jnew, [],
    [ret(alloc('JcInputMappingEventHandler', jinit_JcInputMappingEventHandler, [], false))]).

jmethod('JcInputMappingEventHandler', i, jinit_JcInputMappingEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcInputMappingEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputMappingEventHandler', 'gameKeyEventHandler'))]).

    
jmethod('JcInputMappingEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_inputMappingEventListenerInterface, l_eventListenerInterface),
        do(send(l_inputMappingEventListenerInterface, jm_onInputMappingEvent, [l_eventObject]))]).

