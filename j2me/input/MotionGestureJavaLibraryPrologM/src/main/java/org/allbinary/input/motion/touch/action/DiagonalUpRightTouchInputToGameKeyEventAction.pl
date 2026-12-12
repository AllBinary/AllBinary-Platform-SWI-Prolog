% Generated Code Do Not Modify

jclass('JcDiagonalUpRightTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcDiagonalUpRightTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDiagonalUpRightTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDiagonalUpRightTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDiagonalUpRightTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDiagonalUpRightTouchInputToGameKeyEventAction', 'instance'), new('JcDiagonalUpRightTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcDiagonalUpRightTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDiagonalUpRightTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDiagonalUpRightTouchInputToGameKeyEventAction', jinit_JcDiagonalUpRightTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcDiagonalUpRightTouchInputToGameKeyEventAction', i, jinit_JcDiagonalUpRightTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Diagonal Up Right Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_DIAGONAL_UP_RIGHT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

