% Generated Code Do Not Modify

jclass('JcGameCanvasInputProcessor', 'JcInputProcessor', [], [f_logUtil = null, f_allBinaryGameCanvas = null, f_downGameKeyEventHandler = null, f_upGameKeyEventHandler = null, f_downKeyEventHandler = null, f_smallIntegerSingletonFactory = null, f_inputToGameKeyMapping = null, f_NONE = null, f_gameKeyEventFactory = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameCanvasInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcInputProcessor', jclinit, []))]).

    
jmethod('JcGameCanvasInputProcessor', s, jnew, [l_allBinaryGameCanvas],
    [ret(alloc('JcGameCanvasInputProcessor', jinit_JcGameCanvasInputProcessor, [l_allBinaryGameCanvas], false))]).

jmethod('JcGameCanvasInputProcessor', i, jinit_JcGameCanvasInputProcessor, [l_allBinaryGameCanvas],
    [nop,
        do(nv(this, 'JcInputProcessor', jinit_JcInputProcessor, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_downGameKeyEventHandler), scall('JcDownGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_upGameKeyEventHandler), scall('JcUpGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_downKeyEventHandler), scall('JcDownKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_smallIntegerSingletonFactory), scall('JcSmallIntegerSingletonFactory', jm_getInstance, [])),
        set(fld(this, f_inputToGameKeyMapping), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_allBinaryGameCanvas), l_allBinaryGameCanvas),
        do(send(fld(this, f_inputToGameKeyMapping), jm_init, [fld(this, f_allBinaryGameCanvas)]))]).

    
jmethod('JcGameCanvasInputProcessor', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [fld(this, f_allBinaryGameCanvas), l_keyCode])),
            if(ne(l_gameKey, fld(this, f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [fld(this, f_allBinaryGameCanvas), l_gameKey])),
                do(send(fld(this, f_downGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                do(send(send(fld(this, f_downGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT)]))]),
            local(l_keyCodeAsInteger, send(fld(this, f_smallIntegerSingletonFactory), jm_getAtNoThrow, [l_keyCode])),
            do(send(fld(this, f_downKeyEventHandler), jm_fireEventI, [l_keyCodeAsInteger])),
            do(send(send(fld(this, f_downKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEventI, [l_keyCodeAsInteger]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcGameCanvasInputProcessor', i, jm_keyReleasedByDevice, [l_canvas, l_keyCode, l_deviceId],
    [nop,
        if(any([and(ne(l_canvas, null), not(inst(l_canvas, 'JcCanvas')))]), [ret(sup(this, 'JcInputProcessor', jm_keyReleasedByDevice, [l_canvas, l_keyCode, l_deviceId]))], []),
        do(send(this, jm_removeGameKeyEvent, [l_canvas, l_keyCode, l_deviceId, false]))]).

    
jmethod('JcGameCanvasInputProcessor', i, jm_removeGameKeyEvent, [l_canvas, l_keyCode, l_deviceId, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [l_canvas, l_keyCode])),
            if(ne(l_gameKey, fld(this, f_NONE)), [
                local(l_gameKeyEventSourceInterface, l_canvas),
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [l_gameKeyEventSourceInterface, l_gameKey])),
                do(send(fld(this, f_upGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                do(send(send(fld(this, f_upGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT), l_e]))])], none)]).

