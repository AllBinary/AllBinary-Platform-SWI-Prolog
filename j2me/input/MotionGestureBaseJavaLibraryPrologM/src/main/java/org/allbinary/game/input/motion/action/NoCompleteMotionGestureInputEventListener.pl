% Generated Code Do Not Modify

jclass('JcNoCompleteMotionGestureInputEventListener', 'JcCompleteMotionGestureInputEventListener', [], [], ['instance' = null], 'org.allbinary.game.input.motion.action', class).

jmethod('JcNoCompleteMotionGestureInputEventListener', s, jclinit, [],
    [nop,
        do(scall('JcCompleteMotionGestureInputEventListener', jclinit, [])),
        set(sf('JcNoCompleteMotionGestureInputEventListener', 'instance'), new('JcNoCompleteMotionGestureInputEventListener', []))]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', s, jnew, [],
    [ret(alloc('JcNoCompleteMotionGestureInputEventListener', jinit_JcNoCompleteMotionGestureInputEventListener, [], false))]).

jmethod('JcNoCompleteMotionGestureInputEventListener', i, jinit_JcNoCompleteMotionGestureInputEventListener, [],
    [nop,
        do(nv(this, 'JcCompleteMotionGestureInputEventListener', jinit_JcCompleteMotionGestureInputEventListener, []))]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcCompleteMotionGestureInputEventListener', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', i, jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent],
    [nop,
        if(any([and(ne(l_completeMotionGestureInputEvent, null), not(inst(l_completeMotionGestureInputEvent, 'JcCompleteMotionGestureInputEvent')))]), [ret(sup(this, 'JcCompleteMotionGestureInputEventListener', jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent]))], [])]).

    
jmethod('JcNoCompleteMotionGestureInputEventListener', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoCompleteMotionGestureInputEventListener', 'instance'))]).

