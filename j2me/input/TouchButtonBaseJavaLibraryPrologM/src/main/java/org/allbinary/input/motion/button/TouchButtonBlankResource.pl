% Generated Code Do Not Modify

jclass('JcTouchButtonBlankResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonBlankResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonBlankResource', 'instance'), new('JcTouchButtonBlankResource', []))]).

    
jmethod('JcTouchButtonBlankResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonBlankResource', 'instance'))]).

    
jmethod('JcTouchButtonBlankResource', s, jnew, [],
    [ret(alloc('JcTouchButtonBlankResource', jinit_JcTouchButtonBlankResource, [], false))]).

jmethod('JcTouchButtonBlankResource', i, jinit_JcTouchButtonBlankResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_64_by_64.png", "/touch_button_hint_64_by_64.png"]))]).

