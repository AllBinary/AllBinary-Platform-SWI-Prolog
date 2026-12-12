% Generated Code Do Not Modify

jclass('JcVirtualKeyboardAPI1', 'JcVirtualKeyboard', ['JcVirtualKeyboardEventListenerInterface'], [], ['MIN_API' = 0, 'MAX_API' = 0], 'org.allbinary.android.input.api1', class).

jmethod('JcVirtualKeyboardAPI1', s, jclinit, [],
    [nop,
        do(scall('JcVirtualKeyboard', jclinit, [])),
        set(sf('JcVirtualKeyboardAPI1', 'MIN_API'), 1),
        set(sf('JcVirtualKeyboardAPI1', 'MAX_API'), 2)]).

    
jmethod('JcVirtualKeyboardAPI1', s, jnew, [l_activity],
    [ret(alloc('JcVirtualKeyboardAPI1', jinit_JcVirtualKeyboardAPI1, [l_activity], false))]).

jmethod('JcVirtualKeyboardAPI1', i, jinit_JcVirtualKeyboardAPI1, [l_activity],
    [nop,
        do(nv(this, 'JcVirtualKeyboard', jinit_JcVirtualKeyboard, []))]).

    
jmethod('JcVirtualKeyboardAPI1', i, jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent],
    [nop,
        if(any([and(ne(l_virtualKeyboardEvent, null), not(inst(l_virtualKeyboardEvent, 'JcVirtualKeyboardEvent')))]), [ret(sup(this, 'JcVirtualKeyboard', jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent]))], []),
        do(sup(this, 'JcVirtualKeyboard', jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent]))]).

    
jmethod('JcVirtualKeyboardAPI1', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcVirtualKeyboard', jm_onEvent, [l_eventObject]))], []),
        do(sup(this, 'JcVirtualKeyboard', jm_onEvent, [l_eventObject]))]).

