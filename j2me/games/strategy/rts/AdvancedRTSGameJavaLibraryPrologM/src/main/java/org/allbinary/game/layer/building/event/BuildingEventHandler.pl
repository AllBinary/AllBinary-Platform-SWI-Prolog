% Generated Code Do Not Modify

jclass('JcBuildingEventHandler', 'JcBasicEventHandler', [], [], ['eventHandler' = null], 'org.allbinary.game.layer.building.event', class).

jmethod('JcBuildingEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcBuildingEventHandler', 'eventHandler'), new('JcBuildingEventHandler', []))]).

    
jmethod('JcBuildingEventHandler', s, jnew, [],
    [ret(alloc('JcBuildingEventHandler', jinit_JcBuildingEventHandler, [], false))]).

jmethod('JcBuildingEventHandler', i, jinit_JcBuildingEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcBuildingEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBuildingEventHandler', 'eventHandler'))]).

    
jmethod('JcBuildingEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_buildingEventListenerInterface, l_eventListenerInterface),
        do(send(l_buildingEventListenerInterface, jm_onBuildingEvent, [l_eventObject]))]).

