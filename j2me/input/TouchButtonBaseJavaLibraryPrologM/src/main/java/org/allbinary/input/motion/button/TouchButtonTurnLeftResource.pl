% Generated Code Do Not Modify

jclass('JcTouchButtonTurnLeftResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonTurnLeftResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonTurnLeftResource', 'instance'), new('JcTouchButtonTurnLeftResource', []))]).

    
jmethod('JcTouchButtonTurnLeftResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonTurnLeftResource', 'instance'))]).

    
jmethod('JcTouchButtonTurnLeftResource', s, jnew, [],
    [ret(alloc('JcTouchButtonTurnLeftResource', jinit_JcTouchButtonTurnLeftResource, [], false))]).

jmethod('JcTouchButtonTurnLeftResource', i, jinit_JcTouchButtonTurnLeftResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_turn_left_arrow_64_by_64.png", "/touch_button_turn_left_arrow_hint_64_by_64.png"]))]).

