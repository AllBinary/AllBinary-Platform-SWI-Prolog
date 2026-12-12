% Generated Code Do Not Modify

jclass('JcResizableListenerHandler', 'JObject', [], [], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcResizableListenerHandler', s, jclinit, [],
    [nop,
        set(sf('JcResizableListenerHandler', 'instance'), new('JcResizableListenerHandler', []))]).

jmethod('JcResizableListenerHandler', s, jnew, [],
    [ret(alloc('JcResizableListenerHandler', jinit_JcResizableListenerHandler, [], false))]).

jmethod('JcResizableListenerHandler', i, jinit_JcResizableListenerHandler, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcResizableListenerHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcResizableListenerHandler', 'instance'))]).

    
jmethod('JcResizableListenerHandler', i, jm_setListener, [l_resizableListenerInterface],
    [nop]).

    
jmethod('JcResizableListenerHandler', i, jm_fire, [l_isFullScreen],
    [nop]).

    
jmethod('JcResizableListenerHandler', i, jm_fireEvent, [l_value],
    [nop]).

