% Generated Code Do Not Modify

jclass('JcLeftTrackballInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.trackball.action', class).

jmethod('JcLeftTrackballInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcLeftTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcLeftTrackballInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcLeftTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcLeftTrackballInputToGameKeyEventAction', 'instance'), new('JcLeftTrackballInputToGameKeyEventAction', []))], []),
        ret(sf('JcLeftTrackballInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcLeftTrackballInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcLeftTrackballInputToGameKeyEventAction', jinit_JcLeftTrackballInputToGameKeyEventAction, [], false))]).

jmethod('JcLeftTrackballInputToGameKeyEventAction', i, jinit_JcLeftTrackballInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Left Action", fld(scall('JcTrackballMotionGestureFactory', jm_getInstance, []), f_LEFT), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

