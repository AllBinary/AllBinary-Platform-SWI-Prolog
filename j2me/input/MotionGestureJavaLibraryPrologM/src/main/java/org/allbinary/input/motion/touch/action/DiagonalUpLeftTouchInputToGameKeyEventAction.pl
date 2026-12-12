% Generated Code Do Not Modify

jclass('JcDiagonalUpLeftTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcDiagonalUpLeftTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDiagonalUpLeftTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDiagonalUpLeftTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDiagonalUpLeftTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDiagonalUpLeftTouchInputToGameKeyEventAction', 'instance'), new('JcDiagonalUpLeftTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcDiagonalUpLeftTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDiagonalUpLeftTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDiagonalUpLeftTouchInputToGameKeyEventAction', jinit_JcDiagonalUpLeftTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcDiagonalUpLeftTouchInputToGameKeyEventAction', i, jinit_JcDiagonalUpLeftTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Diagonal Up Left Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_DIAGONAL_UP_LEFT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

