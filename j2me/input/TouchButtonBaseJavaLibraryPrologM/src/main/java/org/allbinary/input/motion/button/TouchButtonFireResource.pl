% Generated Code Do Not Modify

jclass('JcTouchButtonFireResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonFireResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonFireResource', 'instance'), new('JcTouchButtonFireResource', []))]).

    
jmethod('JcTouchButtonFireResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonFireResource', 'instance'))]).

    
jmethod('JcTouchButtonFireResource', s, jnew, [],
    [ret(alloc('JcTouchButtonFireResource', jinit_JcTouchButtonFireResource, [], false))]).

jmethod('JcTouchButtonFireResource', i, jinit_JcTouchButtonFireResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_fire_64_by_64.png", "/touch_button_fire_hint_64_by_64.png"]))]).

