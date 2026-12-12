% Generated Code Do Not Modify

jclass('JcTouchButtonStrafeRightResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonStrafeRightResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonStrafeRightResource', 'instance'), new('JcTouchButtonStrafeRightResource', []))]).

    
jmethod('JcTouchButtonStrafeRightResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonStrafeRightResource', 'instance'))]).

    
jmethod('JcTouchButtonStrafeRightResource', s, jnew, [],
    [ret(alloc('JcTouchButtonStrafeRightResource', jinit_JcTouchButtonStrafeRightResource, [], false))]).

jmethod('JcTouchButtonStrafeRightResource', i, jinit_JcTouchButtonStrafeRightResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_strafe_right_arrow_64_by_64.png", "/touch_button_strafe_right_arrow_hint_64_by_64.png"]))]).

