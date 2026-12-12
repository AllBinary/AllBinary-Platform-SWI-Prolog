% Generated Code Do Not Modify

jclass('JcDownOrientationInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.gyro.action', class).

jmethod('JcDownOrientationInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDownOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDownOrientationInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDownOrientationInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDownOrientationInputToGameKeyEventAction', 'instance'), new('JcDownOrientationInputToGameKeyEventAction', []))], []),
        ret(sf('JcDownOrientationInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDownOrientationInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDownOrientationInputToGameKeyEventAction', jinit_JcDownOrientationInputToGameKeyEventAction, [], false))]).

jmethod('JcDownOrientationInputToGameKeyEventAction', i, jinit_JcDownOrientationInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Down Action", fld(scall('JcOrientationMotionGestureFactory', jm_getInstance, []), f_DOWN), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

