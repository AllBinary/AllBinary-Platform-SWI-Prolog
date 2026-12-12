% Generated Code Do Not Modify

jclass('JcLeftOrientationInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.gyro.action', class).

jmethod('JcLeftOrientationInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcLeftOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcLeftOrientationInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcLeftOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcLeftOrientationInputToGameKeyEventAction', 'instance'), new('JcLeftOrientationInputToGameKeyEventAction', []))], []),
        ret(sf('JcLeftOrientationInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcLeftOrientationInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcLeftOrientationInputToGameKeyEventAction', jinit_JcLeftOrientationInputToGameKeyEventAction, [], false))]).

jmethod('JcLeftOrientationInputToGameKeyEventAction', i, jinit_JcLeftOrientationInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Left Action", fld(scall('JcOrientationMotionGestureFactory', jm_getInstance, []), f_LEFT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

