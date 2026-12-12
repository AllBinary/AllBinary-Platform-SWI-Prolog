% Generated Code Do Not Modify

jclass('JcBasicPlayer', 'JObject', ['JcPlayer', 'JcTimeBaseInterface', 'JcControllable2'], [f_listenersList = null, f_timeBase = null, f_stateP = 0, f_loopCountP = 0], ['CONTROL_TYPE' = null], 'org.allbinary.media.audio', class).

jmethod('JcBasicPlayer', s, jclinit, [],
    [nop,
        set(sf('JcBasicPlayer', 'CONTROL_TYPE'), "ToneControl")]).

    
jmethod('JcBasicPlayer', s, jnew, [],
    [ret(alloc('JcBasicPlayer', jinit_JcBasicPlayer, [], false))]).

jmethod('JcBasicPlayer', i, jinit_JcBasicPlayer, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_listenersList), new('JcBasicArrayListD', [])),
        do(send(this, jm_setLoopCount, [0])),
        do(send(this, jm_setState, [sf('JcPlayer', 'UNREALIZED')]))]).

    
jmethod('JcBasicPlayer', i, jm_getContentType, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcBasicPlayer', i, jm_getControl, [l_controlType],
    [nop,
        ret(new('JcNullControl', []))]).

    
jmethod('JcBasicPlayer', i, jm_getControls, [],
    [nop,
        ret(newarr([0], null))]).

    
jmethod('JcBasicPlayer', i, jm_close, [],
    [nop]).

    
jmethod('JcBasicPlayer', i, jm_addPlayerListener, [l_playerListener],
    [nop,
        if(not(send(fld(this, f_listenersList), jm_contains, [l_playerListener])), [
            do(send(fld(this, f_listenersList), jm_add, [l_playerListener]))], [])]).

    
jmethod('JcBasicPlayer', i, jm_removePlayerListener, [l_playerListener],
    [nop,
        do(send(fld(this, f_listenersList), jm_remove, [l_playerListener]))]).

    
jmethod('JcBasicPlayer', i, jm_getState, [],
    [nop,
        ret(fld(this, f_stateP))]).

    
jmethod('JcBasicPlayer', i, jm_setState, [l_state],
    [nop,
        set(fld(this, f_stateP), l_state)]).

    
jmethod('JcBasicPlayer', i, jm_getDuration, [],
    [nop,
        ret(0)]).

    
jmethod('JcBasicPlayer', i, jm_getMediaTime, [],
    [nop,
        ret(0)]).

    
jmethod('JcBasicPlayer', i, jm_getTimeBase, [],
    [nop,
        ret(fld(this, f_timeBase))]).

    
jmethod('JcBasicPlayer', i, jm_setTimeBase, [l_timeBase],
    [nop,
        set(fld(this, f_timeBase), l_timeBase)]).

    
jmethod('JcBasicPlayer', i, jm_deallocate, [],
    [nop]).

    
jmethod('JcBasicPlayer', i, jm_prefetch, [],
    [nop]).

    
jmethod('JcBasicPlayer', i, jm_realize, [],
    [nop]).

    
jmethod('JcBasicPlayer', i, jm_setLoopCount, [l_count],
    [nop,
        set(fld(this, f_loopCountP), l_count)]).

    
jmethod('JcBasicPlayer', i, jm_getLoopCount, [],
    [nop,
        ret(fld(this, f_loopCountP))]).

    
jmethod('JcBasicPlayer', i, jm_setMediaTime, [l_now],
    [nop,
        ret(0)]).

    
jmethod('JcBasicPlayer', i, jm_start, [],
    [nop,
        do(send(this, jm_setState, [sf('JcPlayer', 'STARTED')]))]).

    
jmethod('JcBasicPlayer', i, jm_stop, [],
    [nop,
        do(send(this, jm_setState, [sf('JcPlayer', 'PREFETCHED')]))]).

    
jmethod('JcBasicPlayer', i, jm_setVolume, [l_leftVolume, l_rightVolume],
    [nop]).

