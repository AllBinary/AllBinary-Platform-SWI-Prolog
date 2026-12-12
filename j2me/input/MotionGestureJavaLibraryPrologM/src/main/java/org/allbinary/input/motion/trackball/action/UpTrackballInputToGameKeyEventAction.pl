% Generated Code Do Not Modify

jclass('JcUpTrackballInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.trackball.action', class).

jmethod('JcUpTrackballInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcUpTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcUpTrackballInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcUpTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcUpTrackballInputToGameKeyEventAction', 'instance'), new('JcUpTrackballInputToGameKeyEventAction', []))], []),
        ret(sf('JcUpTrackballInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcUpTrackballInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcUpTrackballInputToGameKeyEventAction', jinit_JcUpTrackballInputToGameKeyEventAction, [], false))]).

jmethod('JcUpTrackballInputToGameKeyEventAction', i, jinit_JcUpTrackballInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Up Action", fld(scall('JcTrackballMotionGestureFactory', jm_getInstance, []), f_UP), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

