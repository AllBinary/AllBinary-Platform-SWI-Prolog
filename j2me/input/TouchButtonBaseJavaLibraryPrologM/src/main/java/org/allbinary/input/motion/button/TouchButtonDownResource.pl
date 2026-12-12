% Generated Code Do Not Modify

jclass('JcTouchButtonDownResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonDownResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonDownResource', 'instance'), new('JcTouchButtonDownResource', []))]).

    
jmethod('JcTouchButtonDownResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonDownResource', 'instance'))]).

    
jmethod('JcTouchButtonDownResource', s, jnew, [],
    [ret(alloc('JcTouchButtonDownResource', jinit_JcTouchButtonDownResource, [], false))]).

jmethod('JcTouchButtonDownResource', i, jinit_JcTouchButtonDownResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_down_arrow_64_by_64.png", "/touch_button_down_arrow_hint_64_by_64.png"]))]).

