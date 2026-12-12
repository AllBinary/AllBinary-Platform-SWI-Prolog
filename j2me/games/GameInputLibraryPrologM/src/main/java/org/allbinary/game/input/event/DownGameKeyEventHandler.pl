% Generated Code Do Not Modify

jclass('JcDownGameKeyEventHandler', 'JcDownGameKeyEventHandlerBase', [], [f_playerInputIdFactory = null], ['instance' = null, 'instanceArray' = null], 'org.allbinary.game.input.event', class).

jmethod('JcDownGameKeyEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcDownGameKeyEventHandlerBase', jclinit, [])),
        set(sf('JcDownGameKeyEventHandler', 'instance'), new('JcDownGameKeyEventHandler', [])),
        set(sf('JcDownGameKeyEventHandler', 'instanceArray'), arr([new('JcDownGameKeyEventHandlerBase', []), new('JcDownGameKeyEventHandlerBase', []), new('JcDownGameKeyEventHandlerBase', []), new('JcDownGameKeyEventHandlerBase', []), new('JcDownGameKeyEventHandlerBase', []), new('JcDownGameKeyEventHandlerBase', [])]))]).

    
jmethod('JcDownGameKeyEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDownGameKeyEventHandler', 'instance'))]).

    
jmethod('JcDownGameKeyEventHandler', i, jm_getInstanceForDevice, [l_deviceId],
    [nop,
        local(l_playerInputId, send(fld(this, f_playerInputIdFactory), jm_getPlayerForDevice, [l_deviceId])),
        ret(idx(sf('JcDownGameKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcDownGameKeyEventHandler', i, jm_getInstanceForPlayer, [l_playerInputId],
    [nop,
        ret(idx(sf('JcDownGameKeyEventHandler', 'instanceArray'), l_playerInputId))]).

    
jmethod('JcDownGameKeyEventHandler', s, jnew, [],
    [ret(alloc('JcDownGameKeyEventHandler', jinit_JcDownGameKeyEventHandler, [], false))]).

jmethod('JcDownGameKeyEventHandler', i, jinit_JcDownGameKeyEventHandler, [],
    [nop,
        do(nv(this, 'JcDownGameKeyEventHandlerBase', jinit_JcDownGameKeyEventHandlerBase, [])),
        set(fld(this, f_playerInputIdFactory), scall('JcLocalPlayerInputIdFactory', jm_getInstance, []))]).

    
jmethod('JcDownGameKeyEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(sup(this, 'JcDownGameKeyEventHandlerBase', jm_removeAllListeners, [])),
        for([local(l_index, bin(i, sub, alen(sf('JcDownGameKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcDownGameKeyEventHandler', 'instanceArray'), l_index), jm_removeAllListeners, []))])]).

    
jmethod('JcDownGameKeyEventHandler', i, jm_removeListenerSingleThreaded, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcDownGameKeyEventHandlerBase', jm_removeListenerSingleThreaded, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcDownGameKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcDownGameKeyEventHandler', 'instanceArray'), l_index), jm_removeListenerSingleThreaded, [l_eventListenerInterface]))])]).

    
jmethod('JcDownGameKeyEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(sup(this, 'JcDownGameKeyEventHandlerBase', jm_removeListener, [l_eventListenerInterface])),
        for([local(l_index, bin(i, sub, alen(sf('JcDownGameKeyEventHandler', 'instanceArray')), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(sf('JcDownGameKeyEventHandler', 'instanceArray'), l_index), jm_removeListener, [l_eventListenerInterface]))])]).

