% Generated Code Do Not Modify

jclass('JcSingleKeyPressGameKeyFromMotionGestureEventListener', 'JcCompleteMotionGestureInputEventListener', [], [f_logUtil = null], [], 'org.allbinary.game.input.motion.action', class).

jmethod('JcSingleKeyPressGameKeyFromMotionGestureEventListener', s, jclinit, [],
    [nop,
        do(scall('JcCompleteMotionGestureInputEventListener', jclinit, []))]).

jmethod('JcSingleKeyPressGameKeyFromMotionGestureEventListener', s, jnew, [],
    [ret(alloc('JcSingleKeyPressGameKeyFromMotionGestureEventListener', jinit_JcSingleKeyPressGameKeyFromMotionGestureEventListener, [], false))]).

jmethod('JcSingleKeyPressGameKeyFromMotionGestureEventListener', i, jinit_JcSingleKeyPressGameKeyFromMotionGestureEventListener, [],
    [do(nv(this, 'JcCompleteMotionGestureInputEventListener', jinit_JcCompleteMotionGestureInputEventListener, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcSingleKeyPressGameKeyFromMotionGestureEventListener', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcCompleteMotionGestureInputEventListener', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcSingleKeyPressGameKeyFromMotionGestureEventListener', i, jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent],
    [nop,
        if(any([and(ne(l_completeMotionGestureInputEvent, null), not(inst(l_completeMotionGestureInputEvent, 'JcCompleteMotionGestureInputEvent')))]), [ret(sup(this, 'JcCompleteMotionGestureInputEventListener', jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent]))], []),
        try([
            local(l_gameKeyCompleteMotionGestureInputEvent, l_completeMotionGestureInputEvent),
            local(l_gameKeyEvent, send(l_gameKeyCompleteMotionGestureInputEvent, jm_getGameKeyEvent, [])),
            do(send(scall('JcPressGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameKeyEvent]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "onCompleteMotionGestureInputEvent", l_e]))])], none)]).

