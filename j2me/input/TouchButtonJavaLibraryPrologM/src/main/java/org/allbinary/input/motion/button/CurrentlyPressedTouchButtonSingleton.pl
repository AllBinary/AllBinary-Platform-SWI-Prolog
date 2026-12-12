% Generated Code Do Not Modify

jclass('JcCurrentlyPressedTouchButtonSingleton', 'JObject', [], [f_list = null], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcCurrentlyPressedTouchButtonSingleton', s, jclinit, [],
    [nop,
        set(sf('JcCurrentlyPressedTouchButtonSingleton', 'instance'), new('JcCurrentlyPressedTouchButtonSingleton', []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCurrentlyPressedTouchButtonSingleton', 'instance'))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', s, jnew, [],
    [ret(alloc('JcCurrentlyPressedTouchButtonSingleton', jinit_JcCurrentlyPressedTouchButtonSingleton, [], false))]).

jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jinit_JcCurrentlyPressedTouchButtonSingleton, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jm_size, [],
    [nop,
        ret(send(fld(this, f_list), jm_size, []))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jm_removeAt, [l_index],
    [nop,
        ret(send(fld(this, f_list), jm_removeAt, [l_index]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jm_remove, [l_touchButtonInput],
    [nop,
        ret(send(fld(this, f_list), jm_remove, [l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jm_get, [l_index],
    [nop,
        ret(idx(fld(fld(this, f_list), f_objectArray), l_index))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jm_contains, [l_touchButtonInput],
    [nop,
        ret(send(fld(this, f_list), jm_contains, [l_touchButtonInput]))]).

    
jmethod('JcCurrentlyPressedTouchButtonSingleton', i, jm_add, [l_touchButtonInput],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_touchButtonInput]))]).

