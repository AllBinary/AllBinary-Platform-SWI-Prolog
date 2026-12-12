% Generated Code Do Not Modify

jclass('JcGameKeyCompleteMotionGestureInputEvent', 'JcCompleteMotionGestureInputEvent', ['JcGameKeyEventSourceInterface'], [f_gameKeyEventFactory = null, f_SOURCE_ID = 0, f_gameKey = null, f_gameKeyEvent = null, f_inputToGameKeyMapping = null], [], 'org.allbinary.game.input.motion.action', class).

jmethod('JcGameKeyCompleteMotionGestureInputEvent', s, jclinit, [],
    [nop,
        do(scall('JcCompleteMotionGestureInputEvent', jclinit, []))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', s, jnew, [l_name, l_motionGestureInput, l_inputToGameKeyMapping],
    [ret(alloc('JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput, l_inputToGameKeyMapping], false))]).

jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jinit_JcGameKeyCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput, l_inputToGameKeyMapping],
    [nop,
        do(nv(this, 'JcCompleteMotionGestureInputEvent', jinit_JcCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput])),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_SOURCE_ID), fld(fld(this, f_gameKeyEventFactory), f_MOTION_GESTURE_SOURCE_ID)),
        set(fld(this, f_gameKey), sf('JcGameKey', 'NULL_GAME_KEY')),
        set(fld(this, f_gameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        set(fld(this, f_inputToGameKeyMapping), l_inputToGameKeyMapping),
        do(send(scall('JcGameKeyCompleteMotionGestureInputEventFactory', jm_getInstance, []), jm_add, [this])),
        do(send(this, jm_update, []))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_getSourceId, [],
    [nop,
        ret(fld(this, f_SOURCE_ID))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_update, [],
    [nop,
        try([
            do(send(this, jm_setGameKey, [send(fld(this, f_inputToGameKeyMapping), jm_getInstance, [send(send(this, jm_getMotionGestureInput, []), jm_getId, [])])])),
            do(send(this, jm_setGameKeyEvent, [send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, send(this, jm_getGameKey, [])])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_UPDATE), l_e]))])], none)]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_setGameKeyEvent, [l_gameKeyEvent],
    [nop,
        set(fld(this, f_gameKeyEvent), l_gameKeyEvent)]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_getGameKeyEvent, [],
    [nop,
        ret(fld(this, f_gameKeyEvent))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_setGameKey, [l_gameKey],
    [nop,
        set(fld(this, f_gameKey), l_gameKey)]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_getGameKey, [],
    [nop,
        ret(fld(this, f_gameKey))]).

