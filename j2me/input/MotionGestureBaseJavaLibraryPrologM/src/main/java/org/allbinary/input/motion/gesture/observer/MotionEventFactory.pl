% Generated Code Do Not Modify

jclass('JcMotionEventFactory', 'JObject', ['JcAllBinaryEventObjectFactoryInterface'], [f_source = null, f_id = 0], ['index' = 0], 'org.allbinary.input.motion.gesture.observer', class).

jmethod('JcMotionEventFactory', s, jclinit, [],
    [nop,
        set(sf('JcMotionEventFactory', 'index'), 0)]).

    
jmethod('JcMotionEventFactory', s, jnew, [l_source, l_id],
    [ret(alloc('JcMotionEventFactory', jinit_JcMotionEventFactory, [l_source, l_id], false))]).

jmethod('JcMotionEventFactory', i, jinit_JcMotionEventFactory, [l_source, l_id],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_source), l_source),
        set(fld(this, f_id), l_id),
        set(sf('JcMotionEventFactory', 'index'), send(fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_LAST_MOTION), jm_getId, []))]).

    
jmethod('JcMotionEventFactory', i, jm_getInstance, [],
    [nop,
        local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
        local(l_input, send(l_inputFactory, jm_getInstanceById, [post(sf('JcMotionEventFactory', 'index'), i, 1)])),
        if(eq(l_input, fld(l_inputFactory, f_NO_INPUT)), [
            ret(new('JcMotionGestureEvent', [fld(this, f_source), fld(this, f_id), fld(scall('JcTouchMotionGestureFactory', jm_getInstance, []), f_NO_MOTION)]))], [
            ret(new('JcMotionGestureEvent', [fld(this, f_source), fld(this, f_id), l_input]))])]).

