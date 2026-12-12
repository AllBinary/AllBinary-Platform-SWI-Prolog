% Generated Code Do Not Modify

jclass('JcRollLeftOrientationInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.gyro.action', class).

jmethod('JcRollLeftOrientationInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcRollLeftOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcRollLeftOrientationInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcRollLeftOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcRollLeftOrientationInputToGameKeyEventAction', 'instance'), new('JcRollLeftOrientationInputToGameKeyEventAction', []))], []),
        ret(sf('JcRollLeftOrientationInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcRollLeftOrientationInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcRollLeftOrientationInputToGameKeyEventAction', jinit_JcRollLeftOrientationInputToGameKeyEventAction, [], false))]).

jmethod('JcRollLeftOrientationInputToGameKeyEventAction', i, jinit_JcRollLeftOrientationInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Roll Left Action", fld(scall('JcOrientationMotionGestureFactory', jm_getInstance, []), f_ROLL_LEFT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

