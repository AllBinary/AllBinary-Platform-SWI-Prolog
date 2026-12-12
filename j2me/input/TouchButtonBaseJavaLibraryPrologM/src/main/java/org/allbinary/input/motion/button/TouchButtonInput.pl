% Generated Code Do Not Modify

jclass('JcTouchButtonInput', 'JcInput', ['JcGameKeyEventSourceInterface'], [f_logUtil = null, f_gameKeyEventFactory = null, f_TOUCH_BUTTON_SOURCE_ID = 0, f_gameKeyEvent = null], [], 'org.allbinary.input.motion.button', class).

jmethod('JcTouchButtonInput', s, jclinit, [],
    [nop,
        do(scall('JcInput', jclinit, []))]).

    
jmethod('JcTouchButtonInput', s, jnew, [l_id, l_name],
    [ret(alloc('JcTouchButtonInput', jinit_JcTouchButtonInput, [l_id, l_name], false))]).

jmethod('JcTouchButtonInput', i, jinit_JcTouchButtonInput, [l_id, l_name],
    [nop,
        do(nv(this, 'JcInput', jinit_JcInput, [l_id, l_name])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_TOUCH_BUTTON_SOURCE_ID), fld(fld(this, f_gameKeyEventFactory), f_TOUCH_BUTTON_SOURCE_ID)),
        set(fld(this, f_gameKeyEvent), sf('JcGameKeyEvent', 'NONE')),
        local(l_inputFactory, scall('JcInputFactory', jm_getInstance, [])),
        do(send(l_inputFactory, jm_add, [send(this, jm_getId, []), this]))]).

    
jmethod('JcTouchButtonInput', i, jm_update, [l_inputToGameKeyMapping],
    [nop,
        try([
            local(l_gameKey, send(l_inputToGameKeyMapping, jm_getInstance, [send(this, jm_getId, [])])),
            set(fld(this, f_gameKeyEvent), send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey]))], [c(['JcException'], l_e, [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_put, [fld(l_commonStrings, f_EXCEPTION), this, fld(l_commonStrings, f_UPDATE), l_e]))])], none)]).

    
jmethod('JcTouchButtonInput', i, jm_getSourceId, [],
    [nop,
        ret(fld(this, f_TOUCH_BUTTON_SOURCE_ID))]).

    
jmethod('JcTouchButtonInput', i, jm_getGameKeyEvent, [],
    [nop,
        ret(fld(this, f_gameKeyEvent))]).

