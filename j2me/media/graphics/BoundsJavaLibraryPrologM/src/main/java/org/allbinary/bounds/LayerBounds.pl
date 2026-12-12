% Generated Code Do Not Modify

jclass('JcLayerBounds', 'JObject', ['JcBoundsChangeEventListener'], [f_logUtil = null, f_rectangle = null], [], 'org.allbinary.bounds', class).

jmethod('JcLayerBounds', s, jclinit, [],
    [nop]).

    
jmethod('JcLayerBounds', s, jnew, [l_rectangle],
    [ret(alloc('JcLayerBounds', jinit_JcLayerBounds, [l_rectangle], false))]).

jmethod('JcLayerBounds', i, jinit_JcLayerBounds, [l_rectangle],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_rectangle), l_rectangle)]).

    
jmethod('JcLayerBounds', i, jm_getRectangleP, [],
    [nop,
        ret(fld(this, f_rectangle))]).

    
jmethod('JcLayerBounds', i, jm_visit, [l_boundsVisitorInterface],
    [nop]).

    
jmethod('JcLayerBounds', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcLayerBounds', i, jm_onBoundsChangeEvent, [l_boundsChangeEvent],
    [nop,
        set(fld(this, f_rectangle), send(l_boundsChangeEvent, jm_getRectangle, []))]).

