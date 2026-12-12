% Generated Code Do Not Modify

jclass('JcTouchButtonsPaintableFactory', 'JObject', [], [], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonsPaintableFactory', s, jclinit, [],
    [nop]).

jmethod('JcTouchButtonsPaintableFactory', s, jnew, [],
    [ret(alloc('JcTouchButtonsPaintableFactory', jinit_JcTouchButtonsPaintableFactory, [], false))]).

jmethod('JcTouchButtonsPaintableFactory', i, jinit_JcTouchButtonsPaintableFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcTouchButtonsPaintableFactory', s, jm_getInstance, [l_basicColor],
    [nop,
        ret(new('JcTouchButtonsPaintable', [l_basicColor]))]).

