% Generated Code Do Not Modify

jclass('JcTouchButtonStartResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonStartResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonStartResource', 'instance'), new('JcTouchButtonStartResource', []))]).

    
jmethod('JcTouchButtonStartResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonStartResource', 'instance'))]).

    
jmethod('JcTouchButtonStartResource', s, jnew, [],
    [ret(alloc('JcTouchButtonStartResource', jinit_JcTouchButtonStartResource, [], false))]).

jmethod('JcTouchButtonStartResource', i, jinit_JcTouchButtonStartResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_start_64_by_64.png", "/touch_button_start_hint_64_by_64.png"]))]).

