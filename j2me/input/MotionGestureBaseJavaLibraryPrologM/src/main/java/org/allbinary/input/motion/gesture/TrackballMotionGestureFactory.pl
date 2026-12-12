% Generated Code Do Not Modify

jclass('JcTrackballMotionGestureFactory', 'JObject', [], [f_LEFT = null, f_RIGHT = null, f_UP = null, f_DOWN = null], ['instance' = null], 'org.allbinary.input.motion.gesture', class).

jmethod('JcTrackballMotionGestureFactory', s, jclinit, [],
    [nop,
        set(sf('JcTrackballMotionGestureFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcTrackballMotionGestureFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcTrackballMotionGestureFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcTrackballMotionGestureFactory', 'instance'), new('JcTrackballMotionGestureFactory', []))], []),
        ret(sf('JcTrackballMotionGestureFactory', 'instance'))]).

    
jmethod('JcTrackballMotionGestureFactory', s, jnew, [],
    [ret(alloc('JcTrackballMotionGestureFactory', jinit_JcTrackballMotionGestureFactory, [], false))]).

jmethod('JcTrackballMotionGestureFactory', i, jinit_JcTrackballMotionGestureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_MAX, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)),
        set(fld(this, f_LEFT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 26), "L Trackball"])),
        set(fld(this, f_RIGHT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 27), "R Trackball"])),
        set(fld(this, f_UP), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 28), "Up Trackball"])),
        set(fld(this, f_DOWN), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 29), "D Trackball"]))]).

