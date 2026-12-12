% Generated Code Do Not Modify

jclass('JcOrientationMotionGestureFactory', 'JObject', [], [f_LEFT = null, f_RIGHT = null, f_UP = null, f_DOWN = null, f_ROLL_LEFT = null, f_ROLL_RIGHT = null], ['instance' = null], 'org.allbinary.input.gyro', class).

jmethod('JcOrientationMotionGestureFactory', s, jclinit, [],
    [nop,
        set(sf('JcOrientationMotionGestureFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcOrientationMotionGestureFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcOrientationMotionGestureFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcOrientationMotionGestureFactory', 'instance'), new('JcOrientationMotionGestureFactory', []))], []),
        ret(sf('JcOrientationMotionGestureFactory', 'instance'))]).

    
jmethod('JcOrientationMotionGestureFactory', s, jnew, [],
    [ret(alloc('JcOrientationMotionGestureFactory', jinit_JcOrientationMotionGestureFactory, [], false))]).

jmethod('JcOrientationMotionGestureFactory', i, jinit_JcOrientationMotionGestureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_MAX, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)),
        set(fld(this, f_LEFT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 20), "Left Orient"])),
        set(fld(this, f_RIGHT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 21), "Right Orient"])),
        set(fld(this, f_UP), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 22), "Up Orient"])),
        set(fld(this, f_DOWN), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 23), "Down Orient"])),
        set(fld(this, f_ROLL_LEFT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 24), "Roll Left"])),
        set(fld(this, f_ROLL_RIGHT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 25), "Roll Right"]))]).

