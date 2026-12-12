% Generated Code Do Not Modify

jclass('JcDiagonalDownLeftTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcDiagonalDownLeftTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDiagonalDownLeftTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDiagonalDownLeftTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDiagonalDownLeftTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDiagonalDownLeftTouchInputToGameKeyEventAction', 'instance'), new('JcDiagonalDownLeftTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcDiagonalDownLeftTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDiagonalDownLeftTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDiagonalDownLeftTouchInputToGameKeyEventAction', jinit_JcDiagonalDownLeftTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcDiagonalDownLeftTouchInputToGameKeyEventAction', i, jinit_JcDiagonalDownLeftTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Diagonal Down Left Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_DIAGONAL_DOWN_LEFT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

