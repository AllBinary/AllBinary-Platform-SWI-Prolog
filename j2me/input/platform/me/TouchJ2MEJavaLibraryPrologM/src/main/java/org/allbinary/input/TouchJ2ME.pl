% Generated Code Do Not Modify

jclass('JcTouchJ2ME', 'JObject', [], [f_logUtil = null, f_DEVICE_ID = 0, f_motionRecognizer = null], [], 'org.allbinary.input', class).

jmethod('JcTouchJ2ME', s, jclinit, [],
    [nop]).

    
jmethod('JcTouchJ2ME', s, jnew, [],
    [ret(alloc('JcTouchJ2ME', jinit_JcTouchJ2ME, [], false))]).

jmethod('JcTouchJ2ME', i, jinit_JcTouchJ2ME, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_DEVICE_ID), 0),
        set(fld(this, f_motionRecognizer), new('JcAllMotionRecognizer', [])),
        local(l_motionGesturesHandler, send(send(fld(this, f_motionRecognizer), jm_getMotionGestureRecognizer, []), jm_getMotionGesturesHandler, [])),
        do(send(l_motionGesturesHandler, jm_addListenerInterface, [new('JcGameMotionGestureListener', [scall('JcMotionGestureReceiveInterfaceFactory', jm_getInstance, [])])]))]).

    
jmethod('JcTouchJ2ME', i, jm_pointerDragged, [l_x, l_y],
    [nop,
        try([
            do(send(fld(this, f_motionRecognizer), jm_processDraggedMotionEvent, [l_x, l_y, fld(this, f_DEVICE_ID), 0]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "pointerDragged", l_e]))])], none)]).

    
jmethod('JcTouchJ2ME', i, jm_pointerPressed, [l_x, l_y],
    [nop,
        try([
            do(send(fld(this, f_motionRecognizer), jm_processStartMotionEvent, [l_x, l_y, fld(this, f_DEVICE_ID), 0]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "pointerPressed", l_e]))])], none)]).

    
jmethod('JcTouchJ2ME', i, jm_pointerReleased, [l_x, l_y],
    [nop,
        try([
            do(send(fld(this, f_motionRecognizer), jm_processEndMotionEvent, [l_x, l_y, fld(this, f_DEVICE_ID), 0]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, "pointerReleased", l_e]))])], none)]).

