% Generated Code Do Not Modify

jclass('JcResolveCompleteMotionGestureListener', 'JObject', ['JcCompleteMotionGestureListenerInterface'], [f_logUtil = null], [], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcResolveCompleteMotionGestureListener', s, jclinit, [],
    [nop]).

    
jmethod('JcResolveCompleteMotionGestureListener', s, jnew, [],
    [ret(alloc('JcResolveCompleteMotionGestureListener', jinit_JcResolveCompleteMotionGestureListener, [], false))]).

jmethod('JcResolveCompleteMotionGestureListener', i, jinit_JcResolveCompleteMotionGestureListener, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, ["MotionGesture to CompleteMotionGesture Reciever", this, fld(l_commonStrings, f_CONSTRUCTOR)])),
        do(send(scall('JcCompleteMotionGestureInputEventHandler', jm_getInstance, []), jm_addListener, [new('JcGameKeyFromMotionGestureEventListener', [])]))]).

    
jmethod('JcResolveCompleteMotionGestureListener', i, jm_onMotionGestureCompleted, [l_list],
    [nop,
        local(l_configuration, scall('JcMotionGestureConfigurationFactory', jm_getInstance, [])),
        local(l_commandActionsList, send(l_configuration, jm_getAssociateCommandActionsList, [])),
        local(l_size, send(l_commandActionsList, jm_size, [])),
        for([local(l_index, bin(i, sub, l_size, 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_association, idx(fld(l_commandActionsList, f_objectArray), l_index)),
            if(eq(send(l_association, jm_isMotionGestureArrayEquals, [l_list]), true), [
                local(l_completeMotionGestureInputEvent, send(l_association, jm_getCommandAction, [])),
                do(send(scall('JcCompleteMotionGestureInputEventHandler', jm_getInstance, []), jm_fireEvent, [l_completeMotionGestureInputEvent])),
                break], [])])]).

