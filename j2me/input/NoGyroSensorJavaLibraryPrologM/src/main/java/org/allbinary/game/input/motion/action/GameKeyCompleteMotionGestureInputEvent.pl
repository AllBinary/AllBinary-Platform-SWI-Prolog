% Generated Code Do Not Modify

jclass('JcGameKeyCompleteMotionGestureInputEvent', 'JcCompleteMotionGestureInputEvent', ['JcGameKeyEventSourceInterface'], [f_gameKey = null, f_gameKeyEvent = null], [], 'org.allbinary.game.input.motion.action', class).

jmethod('JcGameKeyCompleteMotionGestureInputEvent', s, jclinit, [],
    [nop,
        do(scall('JcCompleteMotionGestureInputEvent', jclinit, []))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', s, jnew, [l_name, l_motionGestureInput, l_inputToGameKeyMapping],
    [ret(alloc('JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput, l_inputToGameKeyMapping], false))]).

jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jinit_JcGameKeyCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput, l_inputToGameKeyMapping],
    [nop,
        do(nv(this, 'JcCompleteMotionGestureInputEvent', jinit_JcCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput])),
        set(fld(this, f_gameKey), sf('JcGameKey', 'NULL_GAME_KEY')),
        set(fld(this, f_gameKeyEvent), sf('JcGameKeyEvent', 'NONE'))]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_getSourceId, [],
    [nop,
        ret(0)]).

    
jmethod('JcGameKeyCompleteMotionGestureInputEvent', i, jm_update, [],
    [nop]).

    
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

