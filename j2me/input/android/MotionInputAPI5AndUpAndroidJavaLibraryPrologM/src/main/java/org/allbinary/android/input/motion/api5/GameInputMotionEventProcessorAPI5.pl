% Generated Code Do Not Modify

jclass('JcGameInputMotionEventProcessorAPI5', 'JcBaseGameInputMotionEventProcessor', [], [f_logUtil = null, f_displayInfo = null, f_motionRecognizerArray = null, f_TOTAL_MINUS_ONE = 0], ['instance' = null], 'org.allbinary.android.input.motion.api5', class).

jmethod('JcGameInputMotionEventProcessorAPI5', s, jclinit, [],
    [nop,
        do(scall('JcBaseGameInputMotionEventProcessor', jclinit, [])),
        set(sf('JcGameInputMotionEventProcessorAPI5', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameInputMotionEventProcessorAPI5', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameInputMotionEventProcessorAPI5', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameInputMotionEventProcessorAPI5', 'instance'), new('JcGameInputMotionEventProcessorAPI5', []))], []),
        ret(sf('JcGameInputMotionEventProcessorAPI5', 'instance'))]).

    
jmethod('JcGameInputMotionEventProcessorAPI5', s, jnew, [],
    [ret(alloc('JcGameInputMotionEventProcessorAPI5', jinit_JcGameInputMotionEventProcessorAPI5, [], false))]).

jmethod('JcGameInputMotionEventProcessorAPI5', i, jinit_JcGameInputMotionEventProcessorAPI5, [],
    [nop,
        do(nv(this, 'JcBaseGameInputMotionEventProcessor', jinit_JcBaseGameInputMotionEventProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        local(l_size, fld(scall('JcGameInputMotionInfoAPI5', jm_getInstance, []), f_MAX_POINTERS)),
        set(fld(this, f_motionRecognizerArray), newarr([l_size], null)),
        set(fld(this, f_TOTAL_MINUS_ONE), l_size),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            set(idx(fld(this, f_motionRecognizerArray), l_index), new('JcAllMotionRecognizer', []))])]).

    
jmethod('JcGameInputMotionEventProcessorAPI5', i, jm_isValid, [l_pointerId],
    [nop,
        if(cmp(gt, l_pointerId, fld(this, f_TOTAL_MINUS_ONE)), [
            local(l_message, "Log that the pointer Ids are not what would be expected or Android has more than what I set my stuff to support pointerId: "),
            do(scall('JcForcedLogUtil', jm_log, [cat(str(l_message), str(l_pointerId)), this])),
            ret(false)], [
            ret(true)])]).

    
jmethod('JcGameInputMotionEventProcessorAPI5', i, jm_process, [l_motionEvent],
    [nop,
        try([
            local(l_action, send(l_motionEvent, jm_getAction, [])),
            local(l_total, alen(fld(this, f_motionRecognizerArray))),
            if(cmp(gt, l_total, send(l_motionEvent, jm_getPointerCount, [])), [
                set(l_total, send(l_motionEvent, jm_getPointerCount, []))], [
                local(l_message, "Log that Android has more pointers than I have expected so increase it motionEvent.getPointerCount(): "),
                do(scall('JcForcedLogUtil', jm_log, [cat(str(l_message), str(send(l_motionEvent, jm_getPointerCount, []))), this]))]),
            local(l_totalMinusOne, bin(i, sub, l_total, 1)),
            if(eq(l_action, sf('JcMotionEvent', 'ACTION_DOWN')), [
                for([local(l_pointerIndex, l_totalMinusOne)], cmp(ge, l_pointerIndex, 0), [do(pre(l_pointerIndex, i, -1))], [
                    local(l_pointerId, send(l_motionEvent, jm_getPointerId, [l_pointerIndex])),
                    if(send(this, jm_isValid, [l_pointerId]), [
                        local(l_scalableListener, send(fld(this, f_displayInfo), jm_getScalableListener, [])),
                        local(l_x, conv(i, bin(d, div, bin(i, sub, send(l_motionEvent, jm_getX, [l_pointerIndex]), send(fld(this, f_displayInfo), jm_getLeft, [])), send(l_scalableListener, jm_getRatio, [send(fld(this, f_displayInfo), jm_getRatio, [])])))),
                        local(l_y, conv(i, bin(d, div, bin(i, sub, send(l_motionEvent, jm_getY, [l_pointerIndex]), send(fld(this, f_displayInfo), jm_getTop, [])), send(l_scalableListener, jm_getRatio, [send(fld(this, f_displayInfo), jm_getRatio, [])])))),
                        do(send(idx(fld(this, f_motionRecognizerArray), l_pointerId), jm_processStartMotionEvent, [l_x, l_y, send(l_motionEvent, jm_getDeviceId, []), 0]))], [])])], [
                if(or(eq(l_action, sf('JcMotionEvent', 'ACTION_UP')), eq(l_action, sf('JcMotionEvent', 'ACTION_CANCEL'))), [
                for([local(l_pointerIndex, l_totalMinusOne)], cmp(ge, l_pointerIndex, 0), [do(pre(l_pointerIndex, i, -1))], [
                    local(l_pointerId, send(l_motionEvent, jm_getPointerId, [l_pointerIndex])),
                    if(send(this, jm_isValid, [l_pointerId]), [
                        local(l_scalableListener, send(fld(this, f_displayInfo), jm_getScalableListener, [])),
                        local(l_x, conv(i, bin(d, div, bin(i, sub, send(l_motionEvent, jm_getX, [l_pointerIndex]), send(fld(this, f_displayInfo), jm_getLeft, [])), send(l_scalableListener, jm_getRatio, [send(fld(this, f_displayInfo), jm_getRatio, [])])))),
                        local(l_y, conv(i, bin(d, div, bin(i, sub, send(l_motionEvent, jm_getY, [l_pointerIndex]), send(fld(this, f_displayInfo), jm_getTop, [])), send(l_scalableListener, jm_getRatio, [send(fld(this, f_displayInfo), jm_getRatio, [])])))),
                        do(send(idx(fld(this, f_motionRecognizerArray), l_pointerId), jm_processEndMotionEvent, [l_x, l_y, send(l_motionEvent, jm_getDeviceId, []), 0]))], [])])], [
                if(eq(l_action, sf('JcMotionEvent', 'ACTION_MOVE')), [
                for([local(l_pointerIndex, l_totalMinusOne)], cmp(ge, l_pointerIndex, 0), [do(pre(l_pointerIndex, i, -1))], [
                    local(l_pointerId, send(l_motionEvent, jm_getPointerId, [l_pointerIndex])),
                    if(send(this, jm_isValid, [l_pointerId]), [
                        local(l_scalableListener, send(fld(this, f_displayInfo), jm_getScalableListener, [])),
                        local(l_x, conv(i, bin(d, div, bin(i, sub, send(l_motionEvent, jm_getX, [l_pointerIndex]), send(fld(this, f_displayInfo), jm_getLeft, [])), send(l_scalableListener, jm_getRatio, [send(fld(this, f_displayInfo), jm_getRatio, [])])))),
                        local(l_y, conv(i, bin(d, div, bin(i, sub, send(l_motionEvent, jm_getY, [l_pointerIndex]), send(fld(this, f_displayInfo), jm_getTop, [])), send(l_scalableListener, jm_getRatio, [send(fld(this, f_displayInfo), jm_getRatio, [])])))),
                        do(send(idx(fld(this, f_motionRecognizerArray), l_pointerId), jm_processDraggedMotionEvent, [l_x, l_y, send(l_motionEvent, jm_getDeviceId, []), 0]))], [])])], [])])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

