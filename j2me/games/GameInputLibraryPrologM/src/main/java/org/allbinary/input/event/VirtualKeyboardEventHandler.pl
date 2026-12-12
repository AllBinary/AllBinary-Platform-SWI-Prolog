% Generated Code Do Not Modify

jclass('JcVirtualKeyboardEventHandler', 'JcBasicEventHandler', [], [f_SHOW_EVENT = null, f_HIDE_EVENT = null], ['gameKeyEventHandler' = null], 'org.allbinary.input.event', class).

jmethod('JcVirtualKeyboardEventHandler', s, jclinit, [],
    [nop,
        do(scall('JcBasicEventHandler', jclinit, [])),
        set(sf('JcVirtualKeyboardEventHandler', 'gameKeyEventHandler'), new('JcVirtualKeyboardEventHandler', []))]).

    
jmethod('JcVirtualKeyboardEventHandler', s, jnew, [],
    [ret(alloc('JcVirtualKeyboardEventHandler', jinit_JcVirtualKeyboardEventHandler, [], false))]).

jmethod('JcVirtualKeyboardEventHandler', i, jinit_JcVirtualKeyboardEventHandler, [],
    [nop,
        do(nv(this, 'JcBasicEventHandler', jinit_JcBasicEventHandler, [])),
        set(fld(this, f_SHOW_EVENT), new('JcVirtualKeyboardEvent', [fld(scall('JcBooleanFactory', jm_getInstance, []), f_TRUE)])),
        set(fld(this, f_HIDE_EVENT), new('JcVirtualKeyboardEvent', [fld(scall('JcBooleanFactory', jm_getInstance, []), f_FALSE)]))]).

    
jmethod('JcVirtualKeyboardEventHandler', s, jm_getInstance, [],
    [nop,
        ret(sf('JcVirtualKeyboardEventHandler', 'gameKeyEventHandler'))]).

    
jmethod('JcVirtualKeyboardEventHandler', i, jm_process, [l_eventObject, l_eventListenerInterface],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcBasicEventHandler', jm_process, [l_eventObject, l_eventListenerInterface]))], []),
        local(l_virtualKeyboardEventListenerInterface, l_eventListenerInterface),
        do(send(l_virtualKeyboardEventListenerInterface, jm_onVirtualKeyboardEvent, [l_eventObject]))]).

    
jmethod('JcVirtualKeyboardEventHandler', i, jm_open, [],
    [nop,
        try([
            do(scall('JcThread', jm_sleep, [120])),
            do(send(this, jm_fireEvent, [fld(this, f_SHOW_EVENT)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "open", l_e]))])], none)]).

    
jmethod('JcVirtualKeyboardEventHandler', i, jm_close, [],
    [nop,
        try([
            do(scall('JcThread', jm_sleep, [120])),
            do(send(this, jm_fireEvent, [fld(this, f_HIDE_EVENT)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_CLOSE), l_e]))])], none)]).

