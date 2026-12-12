% Generated Code Do Not Modify

jclass('JcGameKeyFromMotionGestureEventListener', 'JcCompleteMotionGestureInputEventListener', [], [f_logUtil = null, f_previousGameKeyEvent = null], [], 'org.allbinary.game.input.motion.action', class).

jmethod('JcGameKeyFromMotionGestureEventListener', s, jclinit, [],
    [nop,
        do(scall('JcCompleteMotionGestureInputEventListener', jclinit, []))]).

jmethod('JcGameKeyFromMotionGestureEventListener', s, jnew, [],
    [ret(alloc('JcGameKeyFromMotionGestureEventListener', jinit_JcGameKeyFromMotionGestureEventListener, [], false))]).

jmethod('JcGameKeyFromMotionGestureEventListener', i, jinit_JcGameKeyFromMotionGestureEventListener, [],
    [do(nv(this, 'JcCompleteMotionGestureInputEventListener', jinit_JcCompleteMotionGestureInputEventListener, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_previousGameKeyEvent), sf('JcGameKeyEvent', 'NONE'))]).

    
jmethod('JcGameKeyFromMotionGestureEventListener', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcCompleteMotionGestureInputEventListener', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcGameKeyFromMotionGestureEventListener', i, jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent],
    [nop,
        if(any([and(ne(l_completeMotionGestureInputEvent, null), not(inst(l_completeMotionGestureInputEvent, 'JcCompleteMotionGestureInputEvent')))]), [ret(sup(this, 'JcCompleteMotionGestureInputEventListener', jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent]))], []),
        try([
            local(l_gameKeyCompleteMotionGestureInputEvent, l_completeMotionGestureInputEvent),
            local(l_gameKeyEvent, send(l_gameKeyCompleteMotionGestureInputEvent, jm_getGameKeyEvent, [])),
            if(ne(l_gameKeyEvent, fld(this, f_previousGameKeyEvent)), [
                if(ne(fld(this, f_previousGameKeyEvent), sf('JcGameKeyEvent', 'NONE')), [
                    do(send(scall('JcUpGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [fld(this, f_previousGameKeyEvent)]))], []),
                set(fld(this, f_previousGameKeyEvent), l_gameKeyEvent),
                if(and(ne(l_gameKeyEvent, null), ne(l_gameKeyEvent, sf('JcGameKeyEvent', 'NONE'))), [
                    do(send(scall('JcDownGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameKeyEvent]))], [])], [])], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "onCompleteMotionGestureInputEvent", l_e]))])], none)]).

