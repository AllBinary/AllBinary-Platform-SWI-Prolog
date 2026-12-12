% Generated Code Do Not Modify

jclass('JcWaypointEventHandlerFactory', 'JObject', [], [], ['eventHandlerArray' = null], 'org.allbinary.game.layer.waypoint.event', class).

jmethod('JcWaypointEventHandlerFactory', s, jclinit, [],
    [nop,
        set(sf('JcWaypointEventHandlerFactory', 'eventHandlerArray'), arr([new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', []), new('JcWaypointEventHandler', [])]))]).

jmethod('JcWaypointEventHandlerFactory', s, jnew, [],
    [ret(alloc('JcWaypointEventHandlerFactory', jinit_JcWaypointEventHandlerFactory, [], false))]).

jmethod('JcWaypointEventHandlerFactory', i, jinit_JcWaypointEventHandlerFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcWaypointEventHandlerFactory', s, jm_getInstance, [l_groupInterface],
    [nop,
        local(l_groupId, conv(i, send(l_groupInterface, jm_getGroupId, []))),
        ret(idx(sf('JcWaypointEventHandlerFactory', 'eventHandlerArray'), l_groupId))]).

    
jmethod('JcWaypointEventHandlerFactory', s, jm_removeAll, [],
    [nop,
        for([local(l_index, bin(i, sub, alen(sf('JcWaypointEventHandlerFactory', 'eventHandlerArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcWaypointEventHandlerFactory', 'eventHandlerArray'), l_index), jm_removeAllListeners, []))])]).

