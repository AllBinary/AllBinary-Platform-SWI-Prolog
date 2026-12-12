% Generated Code Do Not Modify

jclass('JcLocalPlayerBuildingEventHandler', 'JcBasicEventHandler', [], [], ['eventHandler' = null], 'org.allbinary.game.layer.building.event', class).

jmethod('JcLocalPlayerBuildingEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcLocalPlayerBuildingEventHandler', 'eventHandler'), new('JcLocalPlayerBuildingEventHandler', []))]).

    
jmethod('JcLocalPlayerBuildingEventHandler', s, jnew, [],
    [ret(alloc('JcLocalPlayerBuildingEventHandler', jinit_JcLocalPlayerBuildingEventHandler, [], false))]).

jmethod('JcLocalPlayerBuildingEventHandler', i, jinit_JcLocalPlayerBuildingEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, []))]).

    
jmethod('JcLocalPlayerBuildingEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcLocalPlayerBuildingEventHandler', 'eventHandler'))]).

    
jmethod('JcLocalPlayerBuildingEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_buildingEventListenerInterface, l_eventListenerInterface),
        do(send(l_buildingEventListenerInterface, jm_onBuildingEvent, [l_eventObject]))]).

