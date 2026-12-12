% Generated Code Do Not Modify

jclass('JcUpOrientationInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.gyro.action', class).

jmethod('JcUpOrientationInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcUpOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcUpOrientationInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcUpOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcUpOrientationInputToGameKeyEventAction', 'instance'), new('JcUpOrientationInputToGameKeyEventAction', []))], []),
        ret(sf('JcUpOrientationInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcUpOrientationInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcUpOrientationInputToGameKeyEventAction', jinit_JcUpOrientationInputToGameKeyEventAction, [], false))]).

jmethod('JcUpOrientationInputToGameKeyEventAction', i, jinit_JcUpOrientationInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Up Action", fld(scall('JcOrientationMotionGestureFactory', jm_getInstance, []), f_UP), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

