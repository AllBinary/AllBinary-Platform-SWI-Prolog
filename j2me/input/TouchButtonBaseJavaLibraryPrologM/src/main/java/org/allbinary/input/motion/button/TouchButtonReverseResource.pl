% Generated Code Do Not Modify

jclass('JcTouchButtonReverseResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonReverseResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonReverseResource', 'instance'), new('JcTouchButtonReverseResource', []))]).

    
jmethod('JcTouchButtonReverseResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonReverseResource', 'instance'))]).

    
jmethod('JcTouchButtonReverseResource', s, jnew, [],
    [ret(alloc('JcTouchButtonReverseResource', jinit_JcTouchButtonReverseResource, [], false))]).

jmethod('JcTouchButtonReverseResource', i, jinit_JcTouchButtonReverseResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_reverse_64_by_64.png", "/touch_button_reverse_hint_64_by_64.png"]))]).

