% Generated Code Do Not Modify

jclass('JcVirtualKeyboardAPI3', 'JcVirtualKeyboard', ['JcVirtualKeyboardEventListenerInterface'], [f_virtualKeyboard = false, f_activity = null, f_showVirtualKeyboardRunnable = null, f_hideVirtualKeyboardRunnable = null], ['MAX_API' = 0, 'MIN_API' = 0], 'org.allbinary.android.input.api3', class).

jmethod('JcVirtualKeyboardAPI3', s, jclinit, [],
    [nop,
        do(scall('JcVirtualKeyboard', jclinit, [])),
        set(sf('JcVirtualKeyboardAPI3', 'MAX_API'), sf('JcInteger', 'MAX_VALUE')),
        set(sf('JcVirtualKeyboardAPI3', 'MIN_API'), 3)]).

    
jmethod('JcVirtualKeyboardAPI3', s, jnew, [l_activity],
    [ret(alloc('JcVirtualKeyboardAPI3', jinit_JcVirtualKeyboardAPI3, [l_activity], false))]).

jmethod('JcVirtualKeyboardAPI3', i, jinit_JcVirtualKeyboardAPI3, [l_activity],
    [nop,
        do(nv(this, 'JcVirtualKeyboard', jinit_JcVirtualKeyboard, [])),
        set(fld(this, f_activity), l_activity),
        set(fld(this, f_showVirtualKeyboardRunnable), new('JcShowVirtualKeyboardRunnable', [fld(this, f_activity)])),
        set(fld(this, f_hideVirtualKeyboardRunnable), new('JcHideVirtualKeyboardRunnable', [fld(this, f_activity)])),
        local(l_virtualKeyboardEventHandler, scall('JcVirtualKeyboardEventHandler', jm_getInstance, [])),
        do(send(l_virtualKeyboardEventHandler, jm_removeAllListeners, [])),
        do(send(l_virtualKeyboardEventHandler, jm_addListenerInterface, [this]))]).

    
jmethod('JcVirtualKeyboardAPI3', i, jm_onEvent, [l_eventObject],
    [nop,
        if(any([and(ne(l_eventObject, null), not(inst(l_eventObject, 'JcAllBinaryEventObject')))]), [ret(sup(this, 'JcVirtualKeyboard', jm_onEvent, [l_eventObject]))], []),
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcVirtualKeyboardAPI3', i, jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent],
    [nop,
        if(any([and(ne(l_virtualKeyboardEvent, null), not(inst(l_virtualKeyboardEvent, 'JcVirtualKeyboardEvent')))]), [ret(sup(this, 'JcVirtualKeyboard', jm_onVirtualKeyboardEvent, [l_virtualKeyboardEvent]))], []),
        local(l_isShow, send(l_virtualKeyboardEvent, jm_getSource, [])),
        if(send(l_isShow, jm_booleanValue, []), [
            do(send(this, jm_showVirtualKeyboard, []))], [
            do(send(this, jm_hideVirtualKeyboard, []))])]).

    
jmethod('JcVirtualKeyboardAPI3', i, jm_forceHide, [],
    [nop,
        do(send(this, jm_hideVirtualKeyboard, []))]).

    
jmethod('JcVirtualKeyboardAPI3', i, jm_hide, [],
    [nop,
        if(fld(this, f_virtualKeyboard), [
            do(send(this, jm_forceHide, []))], [])]).

    
jmethod('JcVirtualKeyboardAPI3', i, jm_showVirtualKeyboard, [],
    [nop,
        do(send(fld(this, f_activity), jm_runOnUiThread, [fld(this, f_showVirtualKeyboardRunnable)])),
        set(fld(this, f_virtualKeyboard), true)]).

    
jmethod('JcVirtualKeyboardAPI3', i, jm_hideVirtualKeyboard, [],
    [nop,
        do(send(fld(this, f_activity), jm_runOnUiThread, [fld(this, f_hideVirtualKeyboardRunnable)])),
        set(fld(this, f_virtualKeyboard), false)]).

