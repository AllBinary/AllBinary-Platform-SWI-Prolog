% Generated Code Do Not Modify

jclass('JcReleaseTouchInputToGameKeyEventAction', 'JcGameKeyCompleteMotionGestureInputEvent', [], [f_NONE = null], ['instance' = null], 'org.allbinary.input.motion.touch.action', class).

jmethod('JcReleaseTouchInputToGameKeyEventAction', s, jclinit, [],
    [nop,
        do(scall('JcGameKeyCompleteMotionGestureInputEvent', jclinit, [])),
        set(sf('JcReleaseTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcReleaseTouchInputToGameKeyEventAction', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcReleaseTouchInputToGameKeyEventAction', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcReleaseTouchInputToGameKeyEventAction', 'instance'), new('JcReleaseTouchInputToGameKeyEventAction', []))], []),
        ret(sf('JcReleaseTouchInputToGameKeyEventAction', 'instance'))]).

    
jmethod('JcReleaseTouchInputToGameKeyEventAction', s, jnew, [],
    [ret(alloc('JcReleaseTouchInputToGameKeyEventAction', jinit_JcReleaseTouchInputToGameKeyEventAction, [], false))]).

jmethod('JcReleaseTouchInputToGameKeyEventAction', i, jinit_JcReleaseTouchInputToGameKeyEventAction, [],
    [nop,
        do(nv(this, 'JcGameKeyCompleteMotionGestureInputEvent', jinit_JcGameKeyCompleteMotionGestureInputEvent, ["Release Action", fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_RELEASED), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        try([
            do(send(this, jm_setGameKey, [fld(this, f_NONE)])),
            do(send(this, jm_setGameKeyEvent, [send(scall('JcGameKeyEventFactory', jm_getInstance, []), jm_getInstanceForInput, [this, fld(this, f_NONE)])]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none)]).

    
jmethod('JcReleaseTouchInputToGameKeyEventAction', i, jm_update, [],
    [nop]).

