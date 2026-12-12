% Generated Code Do Not Modify

jclass('JcUpGameKeyEventHandler', 'JcUpGameKeyEventHandlerBase', [], [f_playerInputIdFactory = null], ['instance' = null, 'instanceArray' = null], 'org.allbinary.game.input.event', class).

jmethod('JcUpGameKeyEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcUpGameKeyEventHandlerBase', jclinit, [])),
        set(sf('JcUpGameKeyEventHandler', 'instance'), new('JcUpGameKeyEventHandler', [])),
        set(sf('JcUpGameKeyEventHandler', 'instanceArray'), arr([new('JcUpGameKeyEventHandlerBase', []), new('JcUpGameKeyEventHandlerBase', []), new('JcUpGameKeyEventHandlerBase', []), new('JcUpGameKeyEventHandlerBase', []), new('JcUpGameKeyEventHandlerBase', []), new('JcUpGameKeyEventHandlerBase', [])]))]).

    
jmethod('JcUpGameKeyEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcUpGameKeyEventHandler', 'instance'))]).

    
jmethod('JcUpGameKeyEventHandler', i, jm_getInstanceForDevice, [l_deviceId],
    [nop,
        local(l_playerInputId, send(fld(this, f_playerInputIdFactory), jm_getPlayerForDevice, [l_deviceId])),
        ret(idx(sf('JcUpGameKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcUpGameKeyEventHandler', i, jm_getInstanceForPlayer, [l_playerInputId],
    [nop,
        ret(idx(sf('JcUpGameKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcUpGameKeyEventHandler', s, jnew, [],
    [ret(alloc('JcUpGameKeyEventHandler', jinit_JcUpGameKeyEventHandler, [], false))]).

jmethod('JcUpGameKeyEventHandler', i, jinit_JcUpGameKeyEventHandler, [],
    [nop,
        do(nv(this, 'JcUpGameKeyEventHandlerBase', jinit_JcUpGameKeyEventHandlerBase, [])),
        set(fld(this, f_playerInputIdFactory), scall('JcLocalPlayerInputIdFactory', jm_getInstance, []))]).

    
jmethod('JcUpGameKeyEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(sup(this, 'JcUpGameKeyEventHandlerBase', jm_removeAllListeners, [])),
        for([local(l_index, bin(i, sub, alen(sf('JcUpGameKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcUpGameKeyEventHandler', 'instanceArray'), l_index), jm_removeAllListeners, []))])]).

    
jmethod('JcUpGameKeyEventHandler', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcUpGameKeyEventHandlerBase', jm_removeListenerSingleThreaded, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcUpGameKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcUpGameKeyEventHandler', 'instanceArray'), l_index), jm_removeListenerSingleThreaded, [l_eventListenerInterface]))])]).

    
jmethod('JcUpGameKeyEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcUpGameKeyEventHandlerBase', jm_removeListener, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcUpGameKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcUpGameKeyEventHandler', 'instanceArray'), l_index), jm_removeListener, [l_eventListenerInterface]))])]).

