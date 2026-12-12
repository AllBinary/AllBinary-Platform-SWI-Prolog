% Generated Code Do Not Modify

jclass('JcUpTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcUpTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcUpTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcUpTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcUpTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcUpTouchInputToGameKeyEventAction', 'instance'), new('JcUpTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcUpTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcUpTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcUpTouchInputToGameKeyEventAction', jinit_JcUpTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcUpTouchInputToGameKeyEventAction', i, jinit_JcUpTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Up Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_UP), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

