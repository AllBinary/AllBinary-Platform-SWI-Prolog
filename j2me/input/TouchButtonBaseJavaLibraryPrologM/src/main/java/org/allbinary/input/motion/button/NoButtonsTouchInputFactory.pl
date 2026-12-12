% Generated Code Do Not Modify

jclass('JcNoButtonsTouchInputFactory', 'JObject', [], [], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcNoButtonsTouchInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcNoButtonsTouchInputFactory', 'instance'), new('JcBaseTouchInput', []))]).

jmethod('JcNoButtonsTouchInputFactory', s, jnew, [],
    [ret(alloc('JcNoButtonsTouchInputFactory', jinit_JcNoButtonsTouchInputFactory, [], false))]).

jmethod('JcNoButtonsTouchInputFactory', i, jinit_JcNoButtonsTouchInputFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNoButtonsTouchInputFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoButtonsTouchInputFactory', 'instance'))]).

