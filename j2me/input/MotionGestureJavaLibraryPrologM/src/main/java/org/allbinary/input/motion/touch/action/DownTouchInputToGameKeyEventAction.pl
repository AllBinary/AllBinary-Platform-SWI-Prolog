% Generated Code Do Not Modify

jclass('JcDownTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcDownTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDownTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDownTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDownTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDownTouchInputToGameKeyEventAction', 'instance'), new('JcDownTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcDownTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDownTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDownTouchInputToGameKeyEventAction', jinit_JcDownTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcDownTouchInputToGameKeyEventAction', i, jinit_JcDownTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Down Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_DOWN), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

