% Generated Code Do Not Modify

jclass('JcFormInputProcessor', 'JcInputProcessor', [], [f_logUtil = null, f_commonStrings = null, f_gameKeyEventFactory = null, f_downKeyEventHandler = null, f_upGameKeyEventHandler = null, f_inputFactory = null, f_platformKeyFactory = null, f_allBinaryGameCanvas = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcFormInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcInputProcessor', jclinit, []))]).

    
jmethod('JcFormInputProcessor', s, jnew, [l_allBinaryGameCanvas],
    [ret(alloc('JcFormInputProcessor', jinit_JcFormInputProcessor, [l_allBinaryGameCanvas], false))]).

jmethod('JcFormInputProcessor', i, jinit_JcFormInputProcessor, [l_allBinaryGameCanvas],
    [nop,
        do(nv(this, 'JcInputProcessor', jinit_JcInputProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_downKeyEventHandler), scall('JcDownKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_upGameKeyEventHandler), scall('JcUpGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_inputFactory), scall('JcInputFactory', jm_getInstance, [])),
        set(fld(this, f_platformKeyFactory), scall('JcPlatformKeyFactory', jm_getInstance, [])),
        set(fld(this, f_allBinaryGameCanvas), l_allBinaryGameCanvas)]).

    
jmethod('JcFormInputProcessor', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        try([
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_inputFactory), f_KEY_CODE_LABEL)]), jm_appendint, [l_keyCode]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(fld(this, f_inputFactory), f_DEVICE_ID_LABEL)]), jm_appendint, [l_deviceId]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_KEY_PRESSED)])),
            local(l_input, send(fld(this, f_inputFactory), jm_getInstanceById, [l_keyCode])),
            local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [fld(this, f_allBinaryGameCanvas), l_input])),
            do(send(fld(this, f_downKeyEventHandler), jm_fireEventForGameKeyEvent, [l_gameKeyEvent]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcFormInputProcessor', i, jm_keyReleasedByDevice, [l_canvas, l_keyCode, l_deviceId],
    [nop,
        if(any([and(ne(l_canvas, null), not(inst(l_canvas, 'JcCanvas')))]), [ret(sup(this, 'JcInputProcessor', jm_keyReleasedByDevice, [l_canvas, l_keyCode, l_deviceId]))], []),
        try([
            local(l_input, send(fld(this, f_inputFactory), jm_getInstanceById, [l_keyCode])),
            if(send(fld(this, f_platformKeyFactory), jm_isEnter, [l_input]), [
                do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_inputFactory), f_KEY_CODE_LABEL)]), jm_appendint, [l_keyCode]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_append, [fld(fld(this, f_inputFactory), f_DEVICE_ID_LABEL)]), jm_appendint, [l_deviceId]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_KEY_RELEASED)])),
                local(l_gameKey, fld(scall('JcGameKeyFactory', jm_getInstance, []), f_KEY_NUM0)),
                local(l_gameKeyEventSourceInterface, l_canvas),
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [l_gameKeyEventSourceInterface, l_gameKey])),
                do(send(fld(this, f_upGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                do(send(send(fld(this, f_upGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent]))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

