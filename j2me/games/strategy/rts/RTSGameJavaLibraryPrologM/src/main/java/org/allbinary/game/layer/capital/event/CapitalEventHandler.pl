% Generated Code Do Not Modify

jclass('JcCapitalEventHandler', 'JcBasicEventHandler', [], [], [], 'org.allbinary.game.layer.capital.event', class).

jmethod('JcCapitalEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, []))]).

    
jmethod('JcCapitalEventHandler', s, jnew, [],
    [ret(alloc('JcCapitalEventHandler', jinit_JcCapitalEventHandler, [], false))]).

jmethod('JcCapitalEventHandler', i, jinit_JcCapitalEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcCapitalEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_capitalEventListenerInterface, l_eventListenerInterface),
        do(send(l_capitalEventListenerInterface, jm_onCapitalChangeEvent, [l_eventObject]))]).

