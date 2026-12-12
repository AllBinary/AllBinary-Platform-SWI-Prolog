% Generated Code Do Not Modify

jclass('JcRightOrientationInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.gyro.action', class).

jmethod('JcRightOrientationInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcRightOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcRightOrientationInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcRightOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcRightOrientationInputToGameKeyEventAction', 'instance'), new('JcRightOrientationInputToGameKeyEventAction', []))], []),
        ret(sf('JcRightOrientationInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcRightOrientationInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcRightOrientationInputToGameKeyEventAction', jinit_JcRightOrientationInputToGameKeyEventAction, [], false))]).

jmethod('JcRightOrientationInputToGameKeyEventAction', i, jinit_JcRightOrientationInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Right Action", fld(scall('JcOrientationMotionGestureFactory', jm_getInstance, []), f_RIGHT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

