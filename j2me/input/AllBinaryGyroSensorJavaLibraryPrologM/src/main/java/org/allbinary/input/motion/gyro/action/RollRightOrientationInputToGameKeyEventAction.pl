% Generated Code Do Not Modify

jclass('JcRollRightOrientationInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.gyro.action', class).

jmethod('JcRollRightOrientationInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcRollRightOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcRollRightOrientationInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcRollRightOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcRollRightOrientationInputToGameKeyEventAction', 'instance'), new('JcRollRightOrientationInputToGameKeyEventAction', []))], []),
        ret(sf('JcRollRightOrientationInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcRollRightOrientationInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcRollRightOrientationInputToGameKeyEventAction', jinit_JcRollRightOrientationInputToGameKeyEventAction, [], false))]).

jmethod('JcRollRightOrientationInputToGameKeyEventAction', i, jinit_JcRollRightOrientationInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Roll Right Action", fld(scall('JcOrientationMotionGestureFactory', jm_getInstance, []), f_ROLL_RIGHT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

