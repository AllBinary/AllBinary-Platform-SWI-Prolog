% Generated Code Do Not Modify

jclass('JcGameEventHandlerUtil', 'JObject', [], [], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameEventHandlerUtil', s, jclinit, [],
    [nop]).

jmethod('JcGameEventHandlerUtil', s, jnew, [],
    [ret(alloc('JcGameEventHandlerUtil', jinit_JcGameEventHandlerUtil, [], false))]).

jmethod('JcGameEventHandlerUtil', i, jinit_JcGameEventHandlerUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameEventHandlerUtil', s, jm_removeAllListeners, [],
    [nop,
        do(send(scall('JcUpGameKeyEventHandler', jm_getInstance, []), jm_removeAllListeners, [])),
        do(send(scall('JcDownGameKeyEventHandler', jm_getInstance, []), jm_removeAllListeners, []))]).

