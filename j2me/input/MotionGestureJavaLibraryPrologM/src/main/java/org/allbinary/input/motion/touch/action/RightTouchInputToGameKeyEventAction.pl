% Generated Code Do Not Modify

jclass('JcRightTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcRightTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcRightTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcRightTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcRightTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcRightTouchInputToGameKeyEventAction', 'instance'), new('JcRightTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcRightTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcRightTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcRightTouchInputToGameKeyEventAction', jinit_JcRightTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcRightTouchInputToGameKeyEventAction', i, jinit_JcRightTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Right Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_RIGHT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

