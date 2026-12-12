% Generated Code Do Not Modify

jclass('JcUpKeyEventHandler', 'JcUpKeyEventHandlerBase', [], [f_playerInputIdFactory = null], ['instance' = null, 'instanceArray' = null], 'org.allbinary.game.input.event', class).

jmethod('JcUpKeyEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcUpKeyEventHandlerBase', jclinit, [])),
        set(sf('JcUpKeyEventHandler', 'instance'), new('JcUpKeyEventHandler', [])),
        set(sf('JcUpKeyEventHandler', 'instanceArray'), arr([new('JcUpKeyEventHandlerBase', []), new('JcUpKeyEventHandlerBase', []), new('JcUpKeyEventHandlerBase', []), new('JcUpKeyEventHandlerBase', []), new('JcUpKeyEventHandlerBase', []), new('JcUpKeyEventHandlerBase', [])]))]).

    
jmethod('JcUpKeyEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUpKeyEventHandler', 'instance'))]).

    
jmethod('JcUpKeyEventHandler', i, jm_getInstanceForDevice, [l_deviceId],
    [nop,
        local(l_playerInputId, send(fld(this, f_playerInputIdFactory), jm_getPlayerForDevice, [l_deviceId])),
        ret(idx(sf('JcUpKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcUpKeyEventHandler', i, jm_getInstanceForPlayer, [l_playerInputId],
    [nop,
        ret(idx(sf('JcUpKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcUpKeyEventHandler', s, jnew, [],
    [ret(alloc('JcUpKeyEventHandler', jinit_JcUpKeyEventHandler, [], false))]).

jmethod('JcUpKeyEventHandler', i, jinit_JcUpKeyEventHandler, [],
    [nop,
        do(nv(this, 'JcUpKeyEventHandlerBase', jinit_JcUpKeyEventHandlerBase, [])),
        set(fld(this, f_playerInputIdFactory), scall('JcLocalPlayerInputIdFactory', jm_getInstance, []))]).

    
jmethod('JcUpKeyEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(sup(this, 'JcUpKeyEventHandlerBase', jm_removeAllListeners, [])),
        for([local(l_index, bin(i, sub, alen(sf('JcUpKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcUpKeyEventHandler', 'instanceArray'), l_index), jm_removeAllListeners, []))])]).

    
jmethod('JcUpKeyEventHandler', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcUpKeyEventHandlerBase', jm_removeListenerSingleThreaded, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcUpKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcUpKeyEventHandler', 'instanceArray'), l_index), jm_removeListenerSingleThreaded, [l_eventListenerInterface]))])]).

    
jmethod('JcUpKeyEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcUpKeyEventHandlerBase', jm_removeListener, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcUpKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcUpKeyEventHandler', 'instanceArray'), l_index), jm_removeListener, [l_eventListenerInterface]))])]).

