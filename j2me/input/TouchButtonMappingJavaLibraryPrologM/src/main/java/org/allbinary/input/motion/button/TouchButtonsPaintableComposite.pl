% Generated Code Do Not Modify

jclass('JcTouchButtonsPaintableComposite', 'JcProcessPaintable', ['JcCompleteMotionGestureInputEventListenerInterface'], [f_logUtil = null, f_commonStrings = null, f_inputMappingInterface = null, f_touchButtonsPaintable = null, f_timeHelper = null, f_released = false, f_METHOD_NAME = null, f_RELEASE = null, f_FAST_REPEAT = null, f_IGNORE = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsPaintableComposite', s, jclinit, [],
    [nop,
        do(scall('JcProcessPaintable', jclinit, []))]).

    
jmethod('JcTouchButtonsPaintableComposite', s, jnew, [l_inputMappingInterface, l_basicColor],
    [ret(alloc('JcTouchButtonsPaintableComposite', jinit_JcTouchButtonsPaintableComposite, [l_inputMappingInterface, l_basicColor], false))]).

jmethod('JcTouchButtonsPaintableComposite', i, jinit_JcTouchButtonsPaintableComposite, [l_inputMappingInterface, l_basicColor],
    [nop,
        do(nv(this, 'JcProcessPaintable', jinit_JcProcessPaintable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_timeHelper), new('JcTimeDelayHelper', [250])),
        set(fld(this, f_released), true),
        set(fld(this, f_METHOD_NAME), "onCompleteMotionGestureInputEvent"),
        set(fld(this, f_RELEASE), "Ignoring: MotionGestureInput Release"),
        set(fld(this, f_FAST_REPEAT), "Ignoring: MotionGestureInput Repeated To Quickly"),
        set(fld(this, f_IGNORE), "Ignoring: Until Released"),
        set(fld(this, f_inputMappingInterface), l_inputMappingInterface),
        do(send(scall('JcCompleteMotionGestureInputEventHandler', jm_getInstance, []), jm_addListenerInterface, [this])),
        set(fld(this, f_touchButtonsPaintable), new('JcTouchButtonsMappingPaintable', [l_basicColor]))]).

    
jmethod('JcTouchButtonsPaintableComposite', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcTouchButtonsPaintableComposite', i, jm_onCompleteMotionGestureInputEvent, [l_completeMotionGestureInputEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "onCompleteMotionGestureInputEvent"])),
            local(l_touchMotionGestureFactory, scall('JcTouchMotionGestureFactory', jm_getInstance, [])),
            local(l_gameKeyCompleteMotionGestureInputEvent, l_completeMotionGestureInputEvent),
            local(l_gameKey, send(l_gameKeyCompleteMotionGestureInputEvent, jm_getGameKey, [])),
            local(l_motionGestureInput, send(l_completeMotionGestureInputEvent, jm_getMotionGestureInput, [])),
            if(eq(l_motionGestureInput, fld(l_touchMotionGestureFactory, f_RELEASED)), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_RELEASE), this, fld(this, f_METHOD_NAME)])),
                set(fld(this, f_released), true),
                ret], []),
            if(and(eq(l_motionGestureInput, fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)), not(send(fld(this, f_timeHelper), jm_isTimeTNT, []))), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_FAST_REPEAT), this, fld(this, f_METHOD_NAME)])),
                ret], []),
            if(not(fld(this, f_released)), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(this, f_IGNORE), this, fld(this, f_METHOD_NAME)])),
                ret], []),
            set(fld(this, f_released), false),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(new('JcStringMaker', []), jm_append, ["GameKey: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_gameKey])]), jm_append, [" MotionGestureInput: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_motionGestureInput])]), jm_toString, []), this, fld(this, f_METHOD_NAME)])),
            do(send(fld(this, f_inputMappingInterface), jm_processInputMapping, [l_gameKey, l_motionGestureInput]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_METHOD_NAME), l_e]))])], none)]).

    
jmethod('JcTouchButtonsPaintableComposite', i, jm_process, [],
    [nop,
        do(send(scall('JcCompleteMotionGestureInputEventHandler', jm_getInstance, []), jm_removeListener, [this]))]).

