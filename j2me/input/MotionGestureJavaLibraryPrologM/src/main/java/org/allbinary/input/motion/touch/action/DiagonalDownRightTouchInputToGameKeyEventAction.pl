% Generated Code Do Not Modify

jclass('JcDiagonalDownRightTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcDiagonalDownRightTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDiagonalDownRightTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDiagonalDownRightTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDiagonalDownRightTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDiagonalDownRightTouchInputToGameKeyEventAction', 'instance'), new('JcDiagonalDownRightTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcDiagonalDownRightTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDiagonalDownRightTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDiagonalDownRightTouchInputToGameKeyEventAction', jinit_JcDiagonalDownRightTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcDiagonalDownRightTouchInputToGameKeyEventAction', i, jinit_JcDiagonalDownRightTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Diagonal Down Right Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_DIAGONAL_DOWN_RIGHT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

