% Generated Code Do Not Modify

jclass('JcCompleteMotionGestureInputEvent', 'JcAllBinaryEventObject', ['JcCompleteMotionGestureInputInterface'], [f_logUtil = null, f_name = null, f_motionGestureInput = null], [], 'org.allbinary.game.input', class).

jmethod('JcCompleteMotionGestureInputEvent', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryEventObject', jclinit, []))]).

    
jmethod('JcCompleteMotionGestureInputEvent', s, jnew, [l_name, l_motionGestureInput],
    [ret(alloc('JcCompleteMotionGestureInputEvent', jinit_JcCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput], false))]).

jmethod('JcCompleteMotionGestureInputEvent', i, jinit_JcCompleteMotionGestureInputEvent, [l_name, l_motionGestureInput],
    [nop,
        do(nv(this, 'JcAllBinaryEventObject', jinit_JcAllBinaryEventObject, [l_motionGestureInput])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_name), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_motionGestureInput), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)),
        do(send(this, jm_setName, [l_name])),
        try([
            do(send(this, jm_setMotionGestureInput, [l_motionGestureInput]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "InputToGameKeyEventAction", l_e]))])], none)]).

    
jmethod('JcCompleteMotionGestureInputEvent', i, jm_setName, [l_name],
    [nop,
        set(fld(this, f_name), l_name)]).

    
jmethod('JcCompleteMotionGestureInputEvent', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcCompleteMotionGestureInputEvent', i, jm_setMotionGestureInput, [l_motionGestureInput],
    [nop,
        set(fld(this, f_motionGestureInput), l_motionGestureInput)]).

    
jmethod('JcCompleteMotionGestureInputEvent', i, jm_getMotionGestureInput, [],
    [nop,
        ret(fld(this, f_motionGestureInput))]).

