% Generated Code Do Not Modify

jclass('JcGameAdState', 'JcGameAdStateBase', ['JcVirtualKeyboardEventListenerInterface'], [], [], 'org.allbinary.game', class).

jmethod('JcGameAdState', s, jclinit, [],
    [nop,
        do(scall('JcGameAdStateBase', jclinit, []))]).

    
jmethod('JcGameAdState', s, jnew, [l_adConfiguration],
    [ret(alloc('JcGameAdState', jinit_JcGameAdState, [l_adConfiguration], false))]).

jmethod('JcGameAdState', i, jinit_JcGameAdState, [l_adConfiguration],
    [nop,
        do(nv(this, 'JcGameAdStateBase', jinit_JcGameAdStateBase, [l_adConfiguration])),
        do(send(scall('JcVirtualKeyboardEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcGameAdState', i, jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent],
    [nop]).

    
jmethod('JcGameAdState', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcGameAdStateBase', jm_onEvent, [l_eventObject]))], []),
        do(sup(this, 'JcGameAdStateBase', jm_onEvent, [l_eventObject]))]).

