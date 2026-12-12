% Generated Code Do Not Modify

jclass('JcTrackballGameInputMotionEventProcessor', 'JcMotionEventProcessor', [], [f_logUtil = null, f_listener = null, f_commonStrings = null], ['PROCESSOR' = null], 'org.allbinary.android.input.motion', class).

jmethod('JcTrackballGameInputMotionEventProcessor', s, jclinit, [],
    [nop,
        do(scall('JcMotionEventProcessor', jclinit, [])),
        set(sf('JcTrackballGameInputMotionEventProcessor', 'PROCESSOR'), new('JcTrackballGameInputMotionEventProcessor', []))]).

    
jmethod('JcTrackballGameInputMotionEventProcessor', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTrackballGameInputMotionEventProcessor', 'PROCESSOR'))]).

    
jmethod('JcTrackballGameInputMotionEventProcessor', s, jnew, [],
    [ret(alloc('JcTrackballGameInputMotionEventProcessor', jinit_JcTrackballGameInputMotionEventProcessor, [], false))]).

jmethod('JcTrackballGameInputMotionEventProcessor', i, jinit_JcTrackballGameInputMotionEventProcessor, [],
    [nop,
        do(nv(this, 'JcMotionEventProcessor', jinit_JcMotionEventProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_listener), new('JcSingleKeyPressGameKeyFromMotionGestureEventListener', [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcTrackballGameInputMotionEventProcessor', i, jm_process, [l_motionEvent],
    [nop,
        try([
            local(l_x, send(l_motionEvent, jm_getX, [])),
            local(l_y, send(l_motionEvent, jm_getY, [])),
            if(cmp(lt, l_x, 0.0), [
                do(send(fld(this, f_listener), jm_onCompleteMotionGestureInputEvent, [scall('JcLeftTrackballInputToGameKeyEventAction', jm_getInstance, [])]))], [
                if(cmp(gt, l_x, 0.0), [
                do(send(fld(this, f_listener), jm_onCompleteMotionGestureInputEvent, [scall('JcRightTrackballInputToGameKeyEventAction', jm_getInstance, [])]))], [])]),
            if(cmp(lt, l_y, 0.0), [
                do(send(fld(this, f_listener), jm_onCompleteMotionGestureInputEvent, [scall('JcUpTrackballInputToGameKeyEventAction', jm_getInstance, [])]))], [
                if(cmp(gt, l_y, 0.0), [
                do(send(fld(this, f_listener), jm_onCompleteMotionGestureInputEvent, [scall('JcDownTrackballInputToGameKeyEventAction', jm_getInstance, [])]))], [])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_PROCESS), l_e]))])], none)]).

