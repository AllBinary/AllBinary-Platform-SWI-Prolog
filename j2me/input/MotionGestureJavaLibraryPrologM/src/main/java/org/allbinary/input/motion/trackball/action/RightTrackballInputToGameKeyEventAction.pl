% Generated Code Do Not Modify

jclass('JcRightTrackballInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.trackball.action', class).

jmethod('JcRightTrackballInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcRightTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcRightTrackballInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcRightTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcRightTrackballInputToGameKeyEventAction', 'instance'), new('JcRightTrackballInputToGameKeyEventAction', []))], []),
        ret(sf('JcRightTrackballInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcRightTrackballInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcRightTrackballInputToGameKeyEventAction', jinit_JcRightTrackballInputToGameKeyEventAction, [], false))]).

jmethod('JcRightTrackballInputToGameKeyEventAction', i, jinit_JcRightTrackballInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Right Action", fld(scall('JcTrackballMotionGestureFactory', jm_getInstance, []), f_RIGHT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

