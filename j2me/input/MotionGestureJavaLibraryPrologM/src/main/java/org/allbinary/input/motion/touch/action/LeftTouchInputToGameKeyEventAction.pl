% Generated Code Do Not Modify

jclass('JcLeftTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcLeftTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcLeftTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcLeftTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcLeftTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcLeftTouchInputToGameKeyEventAction', 'instance'), new('JcLeftTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcLeftTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcLeftTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcLeftTouchInputToGameKeyEventAction', jinit_JcLeftTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcLeftTouchInputToGameKeyEventAction', i, jinit_JcLeftTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Left Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_LEFT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

