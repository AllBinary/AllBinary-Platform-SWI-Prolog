% Generated Code Do Not Modify

jclass('JcMotionEventCircularPool', 'JObject', [], [f_MIN = 0, f_eventPool = null], [], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcMotionEventCircularPool', s, jclinit, [],
    [nop]).

    
jmethod('JcMotionEventCircularPool', s, jm_createPool, [l_id],
    [nop,
        ret(new('JcMotionEventCircularPool', [l_id]))]).

    
jmethod('JcMotionEventCircularPool', s, jnew, [l_id],
    [ret(alloc('JcMotionEventCircularPool', jinit_JcMotionEventCircularPool, [l_id], false))]).

jmethod('JcMotionEventCircularPool', i, jinit_JcMotionEventCircularPool, [l_id],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MIN), send(fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_LAST_MOTION), jm_getId, [])),
        set(fld(this, f_eventPool), new('JcAllBinaryEventCircularPool', [bin(i, sub, bin(i, sub, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX), 1), fld(this, f_MIN))])),
        do(send(fld(this, f_eventPool), jm_initAllBinaryEventCircularPool, [new('JcMotionEventFactory', [fld(this, f_eventPool), l_id])]))]).

    
jmethod('JcMotionEventCircularPool', i, jm_getInstance, [l_motionGestureInput],
    [nop,
        ret(send(fld(this, f_eventPool), jm_getInstance, [bin(i, sub, send(l_motionGestureInput, jm_getId, []), fld(this, f_MIN))]))]).

