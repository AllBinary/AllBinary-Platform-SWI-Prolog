% Generated Code Do Not Modify

jclass('JcBasicTouchInputFactory', 'JObject', [], [f_logUtil = null, f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY = null, f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY = null, f_SPECIAL_BUTTON_SIX = null, f_SPECIAL_BUTTON_FIVE = null, f_SPECIAL_BUTTON_FOUR = null, f_SPECIAL_BUTTON_THREE = null, f_SPECIAL_BUTTON_TWO = null, f_SPECIAL_BUTTON_ONE = null, f_UP = null, f_LEFT = null, f_RIGHT = null, f_DOWN = null, f_NONE = null, f_initialized = false, f_list = null], ['instance' = null], 'org.allbinary.input.motion.button', class).

jmethod('JcBasicTouchInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicTouchInputFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcBasicTouchInputFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcBasicTouchInputFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcBasicTouchInputFactory', 'instance'), new('JcBasicTouchInputFactory', []))], []),
        ret(sf('JcBasicTouchInputFactory', 'instance'))]).

    
jmethod('JcBasicTouchInputFactory', s, jnew, [],
    [ret(alloc('JcBasicTouchInputFactory', jinit_JcBasicTouchInputFactory, [], false))]).

jmethod('JcBasicTouchInputFactory', i, jinit_JcBasicTouchInputFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_initialized), false),
        set(fld(this, f_list), new('JcBasicArrayListD', [])),
        local(l_MAX, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)),
        set(fld(this, f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 41), "Button 7 - Testing Only May Cross Over Key Values"])),
        set(fld(this, f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 42), "Button 8 - Testing Only May Cross Over Key Values"])),
        set(fld(this, f_SPECIAL_BUTTON_SIX), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 30), "Button 6"])),
        set(fld(this, f_SPECIAL_BUTTON_FIVE), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 31), "Button 5"])),
        set(fld(this, f_SPECIAL_BUTTON_FOUR), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 32), "Button 4"])),
        set(fld(this, f_SPECIAL_BUTTON_THREE), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 33), "Button 3"])),
        set(fld(this, f_SPECIAL_BUTTON_TWO), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 34), "Button 2"])),
        set(fld(this, f_SPECIAL_BUTTON_ONE), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 35), "Button 1"])),
        set(fld(this, f_UP), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 36), "Up Button"])),
        set(fld(this, f_LEFT), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 37), "Left Button"])),
        set(fld(this, f_RIGHT), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 38), "Right Button"])),
        set(fld(this, f_DOWN), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 39), "Down Button"])),
        set(fld(this, f_NONE), new('JcTouchButtonInput', [bin(i, sub, l_MAX, 40), "No Button"]))]).

    
jmethod('JcBasicTouchInputFactory', i, jm_init, [l_inputToGameKeyMapping],
    [nop,
        if(not(fld(this, f_initialized)), [
            set(fld(this, f_initialized), true),
            do(send(fld(this, f_list), jm_add, [fld(this, f_UP)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_LEFT)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_RIGHT)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_DOWN)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_TWO)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_FOUR)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_THREE)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_ONE)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_FIVE)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_SIX)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_SIX)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_SEVEN_TESTING_ONLY)])),
            do(send(fld(this, f_list), jm_add, [fld(this, f_SPECIAL_BUTTON_EIGHT_TESTING_ONLY)])),
            do(send(this, jm_updateAllFromList, [fld(this, f_list), l_inputToGameKeyMapping]))], [])]).

    
jmethod('JcBasicTouchInputFactory', i, jm_updateAll, [l_inputToGameKeyMapping],
    [nop,
        do(send(this, jm_updateAllFromList, [fld(this, f_list), l_inputToGameKeyMapping]))]).

    
jmethod('JcBasicTouchInputFactory', i, jm_updateAllFromList, [l_list, l_inputToGameKeyMapping],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_START_LABEL)]), jm_appendint, [send(l_list, jm_size, [])]), jm_toString, []), this, "updateAll"])),
        local(l_touchButtonInput, null),
        for([local(l_index, bin(i, sub, send(l_list, jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_touchButtonInput, idx(fld(l_list, f_objectArray), l_index)),
            do(send(l_touchButtonInput, jm_update, [l_inputToGameKeyMapping]))])]).

    
jmethod('JcBasicTouchInputFactory', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

