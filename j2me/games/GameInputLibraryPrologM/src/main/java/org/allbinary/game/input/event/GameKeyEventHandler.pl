% Generated Code Do Not Modify

jclass('JcGameKeyEventHandler', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_pressGameKeyEventHandler = null, f_upGameKeyEventHandler = null, f_downGameKeyEventHandler = null], ['instance' = null], 'org.allbinary.game.input.event', class).

jmethod('JcGameKeyEventHandler', s, jclinit, [],
    [nop,
        set(sf('JcGameKeyEventHandler', 'instance'), new('JcGameKeyEventHandler', []))]).

jmethod('JcGameKeyEventHandler', s, jnew, [],
    [ret(alloc('JcGameKeyEventHandler', jinit_JcGameKeyEventHandler, [], false))]).

jmethod('JcGameKeyEventHandler', i, jinit_JcGameKeyEventHandler, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_pressGameKeyEventHandler), scall('JcPressGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_upGameKeyEventHandler), scall('JcUpGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_downGameKeyEventHandler), scall('JcDownGameKeyEventHandler', jm_getInstance, []))]).

    
jmethod('JcGameKeyEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameKeyEventHandler', 'instance'))]).

    
jmethod('JcGameKeyEventHandler', i, jm_removeAllListeners, [],
    [nop,
        do(send(fld(this, f_pressGameKeyEventHandler), jm_removeAllListeners, [])),
        do(send(fld(this, f_upGameKeyEventHandler), jm_removeAllListeners, [])),
        do(send(fld(this, f_downGameKeyEventHandler), jm_removeAllListeners, []))]).

    
jmethod('JcGameKeyEventHandler', i, jm_addListenerForPlayer, [l_eventListenerInterface, l_playerInputId],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(l_eventListenerInterface, jm_toString, []), this, fld(fld(this, f_commonStrings), f_ADD_LISTENER)])),
        do(send(fld(this, f_pressGameKeyEventHandler), jm_addListenerSingleThreaded, [l_eventListenerInterface])),
        do(send(send(fld(this, f_upGameKeyEventHandler), jm_getInstanceForPlayer, [l_playerInputId]), jm_addListenerSingleThreaded, [l_eventListenerInterface])),
        do(send(send(fld(this, f_downGameKeyEventHandler), jm_getInstanceForPlayer, [l_playerInputId]), jm_addListenerSingleThreaded, [l_eventListenerInterface]))]).

    
jmethod('JcGameKeyEventHandler', i, jm_addListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(l_eventListenerInterface, jm_toString, []), this, fld(fld(this, f_commonStrings), f_ADD_LISTENER)])),
        do(send(fld(this, f_pressGameKeyEventHandler), jm_addListenerSingleThreaded, [l_eventListenerInterface])),
        do(send(fld(this, f_upGameKeyEventHandler), jm_addListenerSingleThreaded, [l_eventListenerInterface])),
        do(send(fld(this, f_downGameKeyEventHandler), jm_addListenerSingleThreaded, [l_eventListenerInterface]))]).

    
jmethod('JcGameKeyEventHandler', i, jm_removeListener, [l_eventListenerInterface],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(l_eventListenerInterface, jm_toString, []), this, fld(fld(this, f_commonStrings), f_REMOVE_LISTENER)])),
        do(send(fld(this, f_pressGameKeyEventHandler), jm_removeListenerSingleThreaded, [l_eventListenerInterface])),
        do(send(fld(this, f_upGameKeyEventHandler), jm_removeListenerSingleThreaded, [l_eventListenerInterface])),
        do(send(fld(this, f_downGameKeyEventHandler), jm_removeListenerSingleThreaded, [l_eventListenerInterface]))]).

