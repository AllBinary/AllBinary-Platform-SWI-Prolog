% Generated Code Do Not Modify

jclass('JcVirtualKeyboardFactory', 'JObject', [], [], ['virtualKeyboard' = null], 'org.allbinary.android.input', class).

jmethod('JcVirtualKeyboardFactory', s, jclinit, [],
    [nop,
        set(sf('JcVirtualKeyboardFactory', 'virtualKeyboard'), sf('JcVirtualKeyboard', 'NULL_VIRTUAL_KEYBOARD'))]).

jmethod('JcVirtualKeyboardFactory', s, jnew, [],
    [ret(alloc('JcVirtualKeyboardFactory', jinit_JcVirtualKeyboardFactory, [], false))]).

jmethod('JcVirtualKeyboardFactory', i, jinit_JcVirtualKeyboardFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcVirtualKeyboardFactory', s, jm_init, [l_activity],
    [nop,
        local(l_SDK_VERSION, send(scall('JcAndroidInfoFactory', jm_getInstance, []), jm_getVersion, [])),
        if(cmp(le, l_SDK_VERSION, 2), [
            set(sf('JcVirtualKeyboardFactory', 'virtualKeyboard'), new('JcVirtualKeyboardAPI1', [l_activity]))], [
            set(sf('JcVirtualKeyboardFactory', 'virtualKeyboard'), new('JcVirtualKeyboardAPI3', [l_activity]))])]).

    
jmethod('JcVirtualKeyboardFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVirtualKeyboardFactory', 'virtualKeyboard'))]).

