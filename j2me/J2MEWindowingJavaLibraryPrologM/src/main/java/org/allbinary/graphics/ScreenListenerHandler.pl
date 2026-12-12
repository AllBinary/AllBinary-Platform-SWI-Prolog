% Generated Code Do Not Modify

jclass('JcScreenListenerHandler', 'JObject', [], [f_screenListenerInterface = null], ['instance' = null], 'org.allbinary.graphics', class).

jmethod('JcScreenListenerHandler', s, jclinit, [],
    [nop,
        set(sf('JcScreenListenerHandler', 'instance'), new('JcScreenListenerHandler', []))]).

jmethod('JcScreenListenerHandler', s, jnew, [],
    [ret(alloc('JcScreenListenerHandler', jinit_JcScreenListenerHandler, [], false))]).

jmethod('JcScreenListenerHandler', i, jinit_JcScreenListenerHandler, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_screenListenerInterface), new('JcScreenEmptyListener', []))]).

    
jmethod('JcScreenListenerHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcScreenListenerHandler', 'instance'))]).

    
jmethod('JcScreenListenerHandler', i, jm_setListener, [l_screenListenerInterface],
    [nop,
        set(fld(this, f_screenListenerInterface), l_screenListenerInterface)]).

    
jmethod('JcScreenListenerHandler', i, jm_fireWithState, [l_isFullScreen],
    [nop,
        do(send(fld(this, f_screenListenerInterface), jm_onFullScreen, [l_isFullScreen]))]).

    
jmethod('JcScreenListenerHandler', i, jm_fire, [],
    [nop,
        do(send(fld(this, f_screenListenerInterface), jm_onFullScreenDisplay, []))]).

