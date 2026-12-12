% Generated Code Do Not Modify

jclass('JcGameInputMotionEventProcessorAPI1', 'JcBaseGameInputMotionEventProcessor', [], [f_logUtil = null, f_motionRecognizer = null], ['instance' = null], 'org.allbinary.android.input.motion.api1', class).

jmethod('JcGameInputMotionEventProcessorAPI1', s, jclinit, [],
    [nop,
        do(scall('JcBaseGameInputMotionEventProcessor', jclinit, [])),
        set(sf('JcGameInputMotionEventProcessorAPI1', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameInputMotionEventProcessorAPI1', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameInputMotionEventProcessorAPI1', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameInputMotionEventProcessorAPI1', 'instance'), new('JcGameInputMotionEventProcessorAPI1', []))], []),
        ret(sf('JcGameInputMotionEventProcessorAPI1', 'instance'))]).

    
jmethod('JcGameInputMotionEventProcessorAPI1', s, jnew, [],
    [ret(alloc('JcGameInputMotionEventProcessorAPI1', jinit_JcGameInputMotionEventProcessorAPI1, [], false))]).

jmethod('JcGameInputMotionEventProcessorAPI1', i, jinit_JcGameInputMotionEventProcessorAPI1, [],
    [nop,
        do(nv(this, 'JcBaseGameInputMotionEventProcessor', jinit_JcBaseGameInputMotionEventProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_motionRecognizer), new('JcAllMotionRecognizer', []))]).

    
jmethod('JcGameInputMotionEventProcessorAPI1', i, jm_process, [l_motionEvent],
    [nop,
        try([
            local(l_x, conv(i, send(l_motionEvent, jm_getX, []))),
            local(l_y, conv(i, send(l_motionEvent, jm_getY, []))),
            local(l_action, send(l_motionEvent, jm_getAction, [])),
            if(eq(l_action, sf('JcMotionEvent', 'ACTION_DOWN')), [
                do(send(fld(this, f_motionRecognizer), jm_processStartMotionEvent, [l_x, l_y, send(l_motionEvent, jm_getDeviceId, []), 0]))], [
                if(or(eq(l_action, sf('JcMotionEvent', 'ACTION_UP')), eq(l_action, sf('JcMotionEvent', 'ACTION_CANCEL'))), [
                do(send(fld(this, f_motionRecognizer), jm_processEndMotionEvent, [l_x, l_y, send(l_motionEvent, jm_getDeviceId, []), 0]))], [
                if(eq(l_action, sf('JcMotionEvent', 'ACTION_MOVE')), [
                do(send(fld(this, f_motionRecognizer), jm_processDraggedMotionEvent, [l_x, l_y, send(l_motionEvent, jm_getDeviceId, []), 0]))], [])])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

