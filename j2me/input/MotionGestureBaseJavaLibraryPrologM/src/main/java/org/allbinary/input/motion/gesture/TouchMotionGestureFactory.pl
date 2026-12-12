% Generated Code Do Not Modify

jclass('JcTouchMotionGestureFactory', 'JObject', [], [f_LEFT = null, f_RIGHT = null, f_UP = null, f_DOWN = null, f_PRESSED = null, f_RELEASED = null, f_DIAGONAL_DOWN_RIGHT = null, f_DIAGONAL_DOWN_LEFT = null, f_DIAGONAL_UP_RIGHT = null, f_DIAGONAL_UP_LEFT = null, f_SCROLL_UP = null, f_SCROLL_DOWN = null, f_NO_MOTION = null, f_LAST_MOTION = null], ['instance' = null], 'org.allbinary.input.motion.gesture', class).

jmethod('JcTouchMotionGestureFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchMotionGestureFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcTouchMotionGestureFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcTouchMotionGestureFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcTouchMotionGestureFactory', 'instance'), new('JcTouchMotionGestureFactory', []))], []),
        ret(sf('JcTouchMotionGestureFactory', 'instance'))]).

    
jmethod('JcTouchMotionGestureFactory', s, jnew, [],
    [ret(alloc('JcTouchMotionGestureFactory', jinit_JcTouchMotionGestureFactory, [], false))]).

jmethod('JcTouchMotionGestureFactory', i, jinit_JcTouchMotionGestureFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_MAX, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)),
        set(fld(this, f_LEFT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 3), "Left Touch"])),
        set(fld(this, f_RIGHT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 4), "Right Touch"])),
        set(fld(this, f_UP), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 5), "Up Touch"])),
        set(fld(this, f_DOWN), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 6), "Down Touch"])),
        set(fld(this, f_PRESSED), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 7), "Screen Press"])),
        set(fld(this, f_RELEASED), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 8), "Released"])),
        set(fld(this, f_DIAGONAL_DOWN_RIGHT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 9), "Diagonal Dn R"])),
        set(fld(this, f_DIAGONAL_DOWN_LEFT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 10), "Diagonal Dn L"])),
        set(fld(this, f_DIAGONAL_UP_RIGHT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 11), "Diagonal Up R"])),
        set(fld(this, f_DIAGONAL_UP_LEFT), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 12), "Diagonal Up L"])),
        set(fld(this, f_SCROLL_UP), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 13), "Scroll Up"])),
        set(fld(this, f_SCROLL_DOWN), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 14), "Scroll Down"])),
        set(fld(this, f_NO_MOTION), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 2), "No Motion"])),
        set(fld(this, f_LAST_MOTION), new('JcMotionGestureInput', [bin(i, sub, l_MAX, 19), "Last Motion"]))]).

