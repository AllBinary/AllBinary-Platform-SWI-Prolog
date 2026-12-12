% Generated Code Do Not Modify

jclass('JcNullCompleteMotionGestureReceiver', 'JObject', ['JcCompleteMotionGestureListenerInterface'], [f_logUtil = null], [], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcNullCompleteMotionGestureReceiver', s, jclinit, [],
    [nop]).

    
jmethod('JcNullCompleteMotionGestureReceiver', s, jnew, [],
    [ret(alloc('JcNullCompleteMotionGestureReceiver', jinit_JcNullCompleteMotionGestureReceiver, [], false))]).

jmethod('JcNullCompleteMotionGestureReceiver', i, jinit_JcNullCompleteMotionGestureReceiver, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["Null Gesture Reciever", this, fld(l_commonStrings, f_CONSTRUCTOR)]))]).

    
jmethod('JcNullCompleteMotionGestureReceiver', i, jm_onMotionGestureCompleted, [l_list],
    [nop]).

