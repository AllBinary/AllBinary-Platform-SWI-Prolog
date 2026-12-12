% Generated Code Do Not Modify

jclass('JcTouchButtonGenericActionResource', 'JcTouchButtonResource', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonGenericActionResource', s, jclinit, [],
    [nop,
        do(scall('JcTouchButtonResource', jclinit, [])),
        set(sf('JcTouchButtonGenericActionResource', 'instance'), new('JcTouchButtonGenericActionResource', []))]).

    
jmethod('JcTouchButtonGenericActionResource', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchButtonGenericActionResource', 'instance'))]).

    
jmethod('JcTouchButtonGenericActionResource', s, jnew, [],
    [ret(alloc('JcTouchButtonGenericActionResource', jinit_JcTouchButtonGenericActionResource, [], false))]).

jmethod('JcTouchButtonGenericActionResource', i, jinit_JcTouchButtonGenericActionResource, [],
    [nop,
        do(nv(this, 'JcTouchButtonResource', jinit_JcTouchButtonResource, ["/touch_button_generic_action_64_by_64.png", "/touch_button_generic_action_hint_64_by_64.png"]))]).

