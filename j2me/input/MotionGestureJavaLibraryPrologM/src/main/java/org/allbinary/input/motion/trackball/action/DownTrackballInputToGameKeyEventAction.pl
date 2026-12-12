% Generated Code Do Not Modify

jclass('JcDownTrackballInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [], ['instance' = null], 'org.allbinary.input.motion.trackball.action', class).

jmethod('JcDownTrackballInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcDownTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcDownTrackballInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcDownTrackballInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcDownTrackballInputToGameKeyEventAction', 'instance'), new('JcDownTrackballInputToGameKeyEventAction', []))], []),
        ret(sf('JcDownTrackballInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcDownTrackballInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcDownTrackballInputToGameKeyEventAction', jinit_JcDownTrackballInputToGameKeyEventAction, [], false))]).

jmethod('JcDownTrackballInputToGameKeyEventAction', i, jinit_JcDownTrackballInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Down Action", fld(scall('JcTrackballMotionGestureFactory', jm_getInstance, []), f_DOWN), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])]))]).

