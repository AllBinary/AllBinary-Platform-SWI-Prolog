% Generated Code Do Not Modify

jclass('JcGameMotionGestureListener', 'JObject', ['JcMotionGestureEventListener'], [f_logUtil = null, f_commonStrings = null, f_motionGestureCollection = null, f_touchGestureCollection = null, f_signed = null], [], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcGameMotionGestureListener', s, jclinit, [],
    [nop]).

    
jmethod('JcGameMotionGestureListener', s, jnew, [l_signed],
    [ret(alloc('JcGameMotionGestureListener', jinit_JcGameMotionGestureListener, [l_signed], false))]).

jmethod('JcGameMotionGestureListener', i, jinit_JcGameMotionGestureListener, [l_signed],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_motionGestureCollection), new('JcBasicArrayListD', [])),
        set(fld(this, f_touchGestureCollection), new('JcBasicArrayListD', [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_signed), l_signed)]).

    
jmethod('JcGameMotionGestureListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onUpMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onDownMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onLeftMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onRightMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onDiagonalDownRightMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onDiagonalDownLeftMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onDiagonalUpRightMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onDiagonalUpLeftMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_onPressedMotionGestureEvent, [l_ev],
    [nop,
        do(send(fld(this, f_touchGestureCollection), jm_add, [send(l_ev, jm_getMotionGesture, [])]))]).

    
jmethod('JcGameMotionGestureListener', i, jm_released, [l_ev],
    [nop,
        try([
            do(send(fld(this, f_touchGestureCollection), jm_add, [send(l_ev, jm_getMotionGesture, [])])),
            do(send(fld(this, f_signed), jm_onMotionGestureCompleted, [fld(this, f_touchGestureCollection)])),
            do(send(fld(this, f_touchGestureCollection), jm_clear, []))], [c(['JcException'], l_e, [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(l_ev, jm_getMotionGesture, [])])])),
            do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, "release", l_e]))])], none)]).

    
jmethod('JcGameMotionGestureListener', i, jm_onScrolledMotionGestureEvent, [l_motionGestureEvent],
    [nop]).

    
jmethod('JcGameMotionGestureListener', i, jm_onMotionGestureEvent, [l_ev],
    [nop,
        try([
            local(l_motionGestureInput, send(l_ev, jm_getMotionGesture, [])),
            if(eq(l_motionGestureInput, fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_PRESSED)), [
                do(send(this, jm_onPressedMotionGestureEvent, [l_ev]))], [
                if(eq(l_motionGestureInput, fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_RELEASED)), [
                do(send(this, jm_released, [l_ev]))], [
                do(send(fld(this, f_motionGestureCollection), jm_add, [l_motionGestureInput])),
                do(send(fld(this, f_signed), jm_onMotionGestureCompleted, [fld(this, f_motionGestureCollection)])),
                do(send(fld(this, f_motionGestureCollection), jm_clear, [])),
                do(send(fld(this, f_touchGestureCollection), jm_clear, []))])])], [c(['JcException'], l_e, [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)])),
            do(send(l_stringBuffer, jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(l_ev, jm_getMotionGesture, [])])])),
            do(send(fld(this, f_logUtil), jm_put, [send(l_stringBuffer, jm_toString, []), this, "onMotionGestureEvent", l_e]))])], none)]).

