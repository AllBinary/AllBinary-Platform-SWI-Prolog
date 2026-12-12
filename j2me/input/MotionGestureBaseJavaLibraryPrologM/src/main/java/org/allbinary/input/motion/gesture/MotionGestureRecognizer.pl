% Generated Code Do Not Modify

jclass('JcMotionGestureRecognizer', 'JObject', [], [f_logUtil = null, f_j2seMath = null, f_origin = null, f_previous = null, f_intermediate = null, f_line = null, f_motionGesturesHandler = null, f_movedMotionGesturesHandler = null, f_scrolledMotionGesturesHandler = null, f_motionEventCircularPool = null], [], 'org.allbinary.input.motion.gesture', class).

jmethod('JcMotionGestureRecognizer', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionGestureRecognizer', s, jnew, [l_id],
    [ret(alloc('JcMotionGestureRecognizer', jinit_JcMotionGestureRecognizer, [l_id], false))]).

jmethod('JcMotionGestureRecognizer', i, jinit_JcMotionGestureRecognizer, [l_id],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_j2seMath), scall('JcJ2SEMath', jm_getInstance, [])),
        set(fld(this, f_origin), fld(scall('JcPointFactory', jm_getInstance, []), f_ZERO_ZERO)),
        set(fld(this, f_previous), fld(this, f_origin)),
        set(fld(this, f_intermediate), fld(this, f_origin)),
        set(fld(this, f_line), new('JcLine', [fld(this, f_origin), fld(this, f_origin)])),
        set(fld(this, f_motionEventCircularPool), scall('JcMotionEventCircularPool', jm_createPool, [l_id])),
        local(l_motionGesturesHandler, new('JcBasicEventHandler', [])),
        local(l_movedMotionGesturesHandler, l_motionGesturesHandler),
        local(l_scrolledMotionGesturesHandler, l_motionGesturesHandler),
        try([
            set(l_motionGesturesHandler, scall('JcBasicMotionGesturesHandler', jm_getInstance, [])),
            set(l_movedMotionGesturesHandler, scall('JcMovedMotionGesturesHandler', jm_getInstance, [])),
            set(l_scrolledMotionGesturesHandler, scall('JcScrolledMotionGesturesHandler', jm_getInstance, []))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_CONSTRUCTOR), l_e]))])], none),
        set(fld(this, f_motionGesturesHandler), l_motionGesturesHandler),
        set(fld(this, f_movedMotionGesturesHandler), l_movedMotionGesturesHandler),
        set(fld(this, f_scrolledMotionGesturesHandler), l_scrolledMotionGesturesHandler)]).

    
jmethod('JcMotionGestureRecognizer', i, jm_processPressedMotionEvent, [l_current, l_deviceId, l_button],
    [nop,
        set(fld(this, f_intermediate), fld(this, f_origin)),
        set(fld(this, f_previous), fld(this, f_origin)),
        local(l_event, send(fld(this, f_motionEventCircularPool), jm_getInstance, [fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_PRESSED)])),
        do(send(l_event, jm_setPreviousPoint, [fld(this, f_previous)])),
        do(send(l_event, jm_setCurrentPoint, [l_current])),
        do(send(fld(this, f_motionGesturesHandler), jm_fireEvent, [l_event])),
        ret(true)]).

    
jmethod('JcMotionGestureRecognizer', i, jm_processReleasedMotionEvent, [l_current, l_deviceId, l_button],
    [nop,
        local(l_event, send(fld(this, f_motionEventCircularPool), jm_getInstance, [fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_RELEASED)])),
        do(send(l_event, jm_setPreviousPoint, [fld(this, f_previous)])),
        do(send(l_event, jm_setCurrentPoint, [l_current])),
        do(send(fld(this, f_motionGesturesHandler), jm_fireEvent, [l_event])),
        ret(true)]).

    
jmethod('JcMotionGestureRecognizer', i, jm_processDraggedMotionEvent, [l_current, l_deviceId, l_buttonMask],
    [nop,
        if(or(eq(fld(this, f_previous), fld(this, f_origin)), eq(fld(this, f_intermediate), fld(this, f_origin))), [
            set(fld(this, f_previous), l_current),
            set(fld(this, f_intermediate), l_current),
            ret], []),
        do(send(fld(this, f_line), jm_setP1, [fld(this, f_previous)])),
        do(send(fld(this, f_line), jm_setP2, [l_current])),
        local(l_minimumMotionGesture, send(scall('JcMotionGestureConfigurationFactory', jm_getInstance, []), jm_getMinimumMotionGesture, [])),
        if(and(cmp(lt, send(fld(this, f_j2seMath), jm_abs, [conv(d, send(fld(this, f_line), jm_getDeltaX, []))]), l_minimumMotionGesture), cmp(lt, send(fld(this, f_j2seMath), jm_abs, [conv(d, send(fld(this, f_line), jm_getDeltaY, []))]), l_minimumMotionGesture)), [
            set(fld(this, f_intermediate), l_current),
            ret], []),
        local(l_gradient, send(fld(this, f_line), jm_getGradient, [])),
        local(l_absGradient, conv(d, send(fld(this, f_j2seMath), jm_abs, [conv(d, l_gradient)]))),
        local(l_conf, scall('JcMotionGestureConfigurationFactory', jm_getInstance, [])),
        local(l_touchMotionGestureFactory, scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
        local(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_NO_MOTION)),
        local(l_diagonalToleranceHigher, 12.0),
        local(l_diagonalToleranceLower, 12.0),
        if(send(l_conf, jm_isDiagonalMotionGestureAllowed, []), [
            set(l_diagonalToleranceHigher, conv(d, bin(i, sub, 90, send(l_conf, jm_getDiagonalTolerance, [])))),
            set(l_diagonalToleranceLower, conv(d, send(l_conf, jm_getDiagonalTolerance, [])))], []),
        if(cmp(gt, l_absGradient, rt(math_tan, [rt(math_toRadians, [l_diagonalToleranceHigher])])), [
            if(cmp(gt, send(fld(this, f_line), jm_getDeltaY, []), 0.0), [
                set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_UP))], [
                set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_DOWN))])], [
            if(cmp(lt, l_absGradient, rt(math_tan, [rt(math_toRadians, [l_diagonalToleranceLower])])), [
                if(cmp(gt, send(fld(this, f_line), jm_getDeltaX, []), 0.0), [
                    set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_LEFT))], [
                    set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_RIGHT))])], [
                if(cmp(gt, l_gradient, 0.0), [
                    if(cmp(gt, send(fld(this, f_line), jm_getDeltaX, []), 0.0), [
                        set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_DIAGONAL_UP_LEFT))], [
                        set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_DIAGONAL_DOWN_RIGHT))])], [
                    if(cmp(gt, send(fld(this, f_line), jm_getDeltaX, []), 0.0), [
                        set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_DIAGONAL_DOWN_LEFT))], [
                        set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_DIAGONAL_UP_RIGHT))])])])]),
        set(fld(this, f_previous), l_current),
        set(fld(this, f_intermediate), l_current),
        local(l_event, send(fld(this, f_motionEventCircularPool), jm_getInstance, [l_newMotionGesture])),
        do(send(l_event, jm_setPreviousPoint, [fld(this, f_previous)])),
        do(send(l_event, jm_setCurrentPoint, [l_current])),
        do(send(fld(this, f_motionGesturesHandler), jm_fireEvent, [l_event])),
        ret]).

    
jmethod('JcMotionGestureRecognizer', i, jm_processMovedMotionEvent, [l_current, l_deviceId, l_button],
    [nop,
        local(l_event, send(fld(this, f_motionEventCircularPool), jm_getInstance, [fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)])),
        do(send(l_event, jm_setPreviousPoint, [fld(this, f_previous)])),
        do(send(l_event, jm_setCurrentPoint, [l_current])),
        do(send(fld(this, f_movedMotionGesturesHandler), jm_fireEvent, [l_event])),
        ret(true)]).

    
jmethod('JcMotionGestureRecognizer', i, jm_processScrolledMotionEvent, [l_current, l_deviceId, l_button],
    [nop,
        local(l_touchMotionGestureFactory, scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
        local(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_NO_MOTION)),
        if(cmp(gt, l_button, 0), [
            set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_SCROLL_UP))], [
            if(cmp(lt, l_button, 0), [
            set(l_newMotionGesture, fld(l_touchMotionGestureFactory, f_SCROLL_DOWN))], [])]),
        local(l_event, send(fld(this, f_motionEventCircularPool), jm_getInstance, [l_newMotionGesture])),
        do(send(l_event, jm_setPreviousPoint, [fld(this, f_previous)])),
        do(send(l_event, jm_setCurrentPoint, [l_current])),
        do(send(fld(this, f_scrolledMotionGesturesHandler), jm_fireEvent, [l_event])),
        ret(true)]).

    
jmethod('JcMotionGestureRecognizer', i, jm_getMotionGesturesHandler, [],
    [nop,
        ret(fld(this, f_motionGesturesHandler))]).

