% Generated Code Do Not Modify

jclass('JcVirtualKeyboard', 'JObject', [], [], ['NULL_VIRTUAL_KEYBOARD' = null], 'org.allbinary.android.input', class).

jmethod('JcVirtualKeyboard', s, jclinit, [],
    [nop,
        set(sf('JcVirtualKeyboard', 'NULL_VIRTUAL_KEYBOARD'), new('JcVirtualKeyboard', []))]).

jmethod('JcVirtualKeyboard', s, jnew, [],
    [ret(alloc('JcVirtualKeyboard', jinit_JcVirtualKeyboard, [], false))]).

jmethod('JcVirtualKeyboard', i, jinit_JcVirtualKeyboard, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcVirtualKeyboard', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcVirtualKeyboard', i, jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent],
    [nop]).

    
jmethod('JcVirtualKeyboard', i, jm_forceHide, [],
    [nop]).

    
jmethod('JcVirtualKeyboard', i, jm_hide, [],
    [nop]).

