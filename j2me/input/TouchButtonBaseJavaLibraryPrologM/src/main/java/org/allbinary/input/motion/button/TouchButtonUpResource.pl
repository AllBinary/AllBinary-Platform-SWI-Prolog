% Generated Code Do Not Modify

jclass('JcTouchButtonUpResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonUpResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonUpResource', 'instance'), new('JcTouchButtonUpResource', []))]).

    
jmethod('JcTouchButtonUpResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonUpResource', 'instance'))]).

    
jmethod('JcTouchButtonUpResource', s, jnew, [],
    [ret(alloc('JcTouchButtonUpResource', jinit_JcTouchButtonUpResource, [], false))]).

jmethod('JcTouchButtonUpResource', i, jinit_JcTouchButtonUpResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_up_arrow_64_by_64.png", "/touch_button_up_arrow_hint_64_by_64.png"]))]).

