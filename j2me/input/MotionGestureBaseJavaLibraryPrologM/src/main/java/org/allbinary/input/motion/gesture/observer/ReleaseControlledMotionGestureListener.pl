% Generated Code Do Not Modify

jclass('JcReleaseControlledMotionGestureListener', 'JObject', ['JcMotionGestureEventListener'], [f_logUtil = null, f_commonStrings = null, f_currentMotionGesture = null, f_isMouseGestureOccurring = false, f_motionGestureCollection = null, f_signed = null], [], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcReleaseControlledMotionGestureListener', s, jclinit, [],
    [nop]).

    
jmethod('JcReleaseControlledMotionGestureListener', s, jnew, [l_signed],
    [ret(alloc('JcReleaseControlledMotionGestureListener', jinit_JcReleaseControlledMotionGestureListener, [l_signed], false))]).

jmethod('JcReleaseControlledMotionGestureListener', i, jinit_JcReleaseControlledMotionGestureListener, [l_signed],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_currentMotionGesture), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)),
        set(fld(this, f_isMouseGestureOccurring), false),
        set(fld(this, f_motionGestureCollection), new('JcBasicArrayListD', [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_signed), l_signed)]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onUpMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onDownMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onLeftMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onRightMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onDiagonalDownRightMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onDiagonalDownLeftMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onDiagonalUpRightMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onDiagonalUpLeftMotionGestureEvent, [l_ev],
    [nop,
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onPressedMotionGestureEvent, [l_ev],
    [nop,
        set(fld(this, f_isMouseGestureOccurring), true),
        set(fld(this, f_currentMotionGesture), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)),
        do(send(this, jm_onMotionGestureEvent, [l_ev]))]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onScrolledMotionGestureEvent, [l_motionGestureEvent],
    [nop]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_released, [l_ev],
    [nop,
        try([
            if(eq(fld(this, f_isMouseGestureOccurring), false), [
                ret], []),
            set(fld(this, f_isMouseGestureOccurring), false),
            do(send(fld(this, f_signed), jm_onMotionGestureCompleted, [fld(this, f_motionGestureCollection)])),
            do(send(fld(this, f_motionGestureCollection), jm_clear, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [send(l_ev, jm_getMotionGesture, [])])]), jm_toString, []), this, "release", l_e]))])], none)]).

    
jmethod('JcReleaseControlledMotionGestureListener', i, jm_onMotionGestureEvent, [l_ev],
    [nop,
        if(eq(fld(this, f_isMouseGestureOccurring), false), [
            ret], []),
        local(l_motionGestureInput, send(l_ev, jm_getMotionGesture, [])),
        if(eq(l_motionGestureInput, fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_PRESSED)), [
            do(send(this, jm_onPressedMotionGestureEvent, [l_ev]))], [
            if(eq(l_motionGestureInput, fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_RELEASED)), [
            do(send(this, jm_released, [l_ev]))], [
            if(ne(fld(this, f_currentMotionGesture), l_motionGestureInput), [
                set(fld(this, f_currentMotionGesture), l_motionGestureInput),
                do(send(fld(this, f_motionGestureCollection), jm_add, [send(l_ev, jm_getMotionGesture, [])]))], [])])])]).

