% Generated Code Do Not Modify

jclass('JcTouchScreenTypeFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchScreenTypeFactory', s, jclinit, [],
    [nop,
        set(sf('JcTouchScreenTypeFactory', 'instance'), new('JcTouchScreenTypeFactory', []))]).

    
jmethod('JcTouchScreenTypeFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcTouchScreenTypeFactory', 'instance'))]).

    
jmethod('JcTouchScreenTypeFactory', s, jnew, [],
    [ret(alloc('JcTouchScreenTypeFactory', jinit_JcTouchScreenTypeFactory, [], false))]).

jmethod('JcTouchScreenTypeFactory', i, jinit_JcTouchScreenTypeFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_touchScreenFactory, scall('JcTouchScreenFactory', jm_getInstance, [])),
        do(send(l_touchScreenFactory, jm_setTouch, [false]))]).

