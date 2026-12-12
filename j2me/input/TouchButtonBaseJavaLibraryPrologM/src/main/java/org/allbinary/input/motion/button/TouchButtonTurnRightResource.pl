% Generated Code Do Not Modify

jclass('JcTouchButtonTurnRightResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonTurnRightResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonTurnRightResource', 'instance'), new('JcTouchButtonTurnRightResource', []))]).

    
jmethod('JcTouchButtonTurnRightResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonTurnRightResource', 'instance'))]).

    
jmethod('JcTouchButtonTurnRightResource', s, jnew, [],
    [ret(alloc('JcTouchButtonTurnRightResource', jinit_JcTouchButtonTurnRightResource, [], false))]).

jmethod('JcTouchButtonTurnRightResource', i, jinit_JcTouchButtonTurnRightResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_turn_right_arrow_64_by_64.png", "/touch_button_turn_right_arrow_hint_64_by_64.png"]))]).

