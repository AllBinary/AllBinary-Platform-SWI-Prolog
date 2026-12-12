% Generated Code Do Not Modify

jclass('JcDownKeyEventHandler', 'JcDownKeyEventHandlerBase', [], [f_playerInputIdFactory = null], ['instance' = null, 'instanceArray' = null], 'org.allbinary.game.input.event', class).

jmethod('JcDownKeyEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcDownKeyEventHandlerBase', jclinit, [])),
        set(sf('JcDownKeyEventHandler', 'instance'), new('JcDownKeyEventHandler', [])),
        set(sf('JcDownKeyEventHandler', 'instanceArray'), arr([new('JcDownKeyEventHandlerBase', []), new('JcDownKeyEventHandlerBase', []), new('JcDownKeyEventHandlerBase', []), new('JcDownKeyEventHandlerBase', []), new('JcDownKeyEventHandlerBase', []), new('JcDownKeyEventHandlerBase', [])]))]).

    
jmethod('JcDownKeyEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDownKeyEventHandler', 'instance'))]).

    
jmethod('JcDownKeyEventHandler', i, jm_getInstanceForDevice, [l_deviceId],
    [nop,
        local(l_playerInputId, send(fld(this, f_playerInputIdFactory), jm_getPlayerForDevice, [l_deviceId])),
        ret(idx(sf('JcDownKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcDownKeyEventHandler', i, jm_getInstanceForPlayer, [l_playerInputId],
    [nop,
        ret(idx(sf('JcDownKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcDownKeyEventHandler', s, jnew, [],
    [ret(alloc('JcDownKeyEventHandler', jinit_JcDownKeyEventHandler, [], false))]).

jmethod('JcDownKeyEventHandler', i, jinit_JcDownKeyEventHandler, [],
    [nop,
        do(nv(this, 'JcDownKeyEventHandlerBase', jinit_JcDownKeyEventHandlerBase, [])),
        set(fld(this, f_playerInputIdFactory), scall('JcLocalPlayerInputIdFactory', jm_getInstance, []))]).

    
jmethod('JcDownKeyEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(sup(this, 'JcDownKeyEventHandlerBase', jm_removeAllListeners, [])),
        for([local(l_index, bin(i, sub, alen(sf('JcDownKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcDownKeyEventHandler', 'instanceArray'), l_index), jm_removeAllListeners, []))])]).

    
jmethod('JcDownKeyEventHandler', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcDownKeyEventHandlerBase', jm_removeListenerSingleThreaded, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcDownKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcDownKeyEventHandler', 'instanceArray'), l_index), jm_removeListenerSingleThreaded, [l_eventListenerInterface]))])]).

    
jmethod('JcDownKeyEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcDownKeyEventHandlerBase', jm_removeListener, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcDownKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcDownKeyEventHandler', 'instanceArray'), l_index), jm_removeListener, [l_eventListenerInterface]))])]).

