% Generated Code Do Not Modify

jclass('JcTouchButtonStrafeLeftResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonStrafeLeftResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonStrafeLeftResource', 'instance'), new('JcTouchButtonStrafeLeftResource', []))]).

    
jmethod('JcTouchButtonStrafeLeftResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonStrafeLeftResource', 'instance'))]).

    
jmethod('JcTouchButtonStrafeLeftResource', s, jnew, [],
    [ret(alloc('JcTouchButtonStrafeLeftResource', jinit_JcTouchButtonStrafeLeftResource, [], false))]).

jmethod('JcTouchButtonStrafeLeftResource', i, jinit_JcTouchButtonStrafeLeftResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_strafe_left_arrow_64_by_64.png", "/touch_button_strafe_left_arrow_hint_64_by_64.png"]))]).

