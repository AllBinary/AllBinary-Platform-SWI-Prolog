% Generated Code Do Not Modify

jclass('JcNoCompleteMotionGestureInputEventListener', 'JObject', ['JcCompleteMotionGestureInputEventListenerInterface'], [], ['instance' = null], 'org.allbinary.game.input.motion.action', class).

jmethod('JcNoCompleteMotionGestureInputEventListener', s, jclinit, [],
    [nop,
        set(sf('JcNoCompleteMotionGestureInputEventListener', 'instance'), new('JcNoCompleteMotionGestureInputEventListener', []))]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', s, jnew, [],
    [ret(alloc('JcNoCompleteMotionGestureInputEventListener', jinit_JcNoCompleteMotionGestureInputEventListener, [], false))]).

jmethod('JcNoCompleteMotionGestureInputEventListener', i, jinit_JcNoCompleteMotionGestureInputEventListener, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', i, jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent],
    [nop]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoCompleteMotionGestureInputEventListener', 'instance'))]).

