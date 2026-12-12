% Generated Code Do Not Modify

jclass('JcGameCommandCanvas', 'JcMyCanvas', ['JcMenuListener', 'JcDisplayChangeEventListener', 'JcUpdateMyFontInterface'], [f_repaintProcessor = null, f_gameInputStrings = null, f_foregroundBasicColor = null, f_backgroundBasicColor = null, f_inputToGameKeyMapping = null, f_gameKeyFactory = null, f_gameKeyEventFactory = null, f_downGameKeyEventHandler = null, f_upGameKeyEventHandler = null, f_repaintBehavior = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_foregroundColor = 0, f_backgroundColor = 0, f_menuInputProcessor = null, f_menuPaintable = null, f_menuForm = null, f_isSingleKeyRepeatableProcessing = false, f_fontHeight = 0], ['id' = 0], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameCommandCanvas', s, jclinit, [],
    [nop,
        do(scall('JcMyCanvas', jclinit, [])),
        set(sf('JcGameCommandCanvas', 'id'), 0)]).

    
jmethod('JcGameCommandCanvas', s, jnew, [l_cmdListener, l_name, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcGameCommandCanvas', jinit_JcGameCommandCanvas, [l_cmdListener, l_name, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcGameCommandCanvas', i, jinit_JcGameCommandCanvas, [l_cmdListener, l_name, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcMyCanvas', jinit_JcMyCanvas, [l_name, fld(scall('JcCanvasStrings', jm_getInstance, []), f_EMPTY_CHILD_NAME_LIST)])),
        set(fld(this, f_repaintProcessor), send(scall('JcScreenRepaintProcessorFactory', jm_getInstance, []), jm_create, [this])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_inputToGameKeyMapping), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])),
        set(fld(this, f_gameKeyFactory), scall('JcGameKeyFactory', jm_getInstance, [])),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_downGameKeyEventHandler), scall('JcDownGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_upGameKeyEventHandler), scall('JcUpGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_menuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])),
        set(fld(this, f_menuPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_menuForm), scall('JcPaintableForm', jm_getNullPaintableForm, [])),
        set(fld(this, f_isSingleKeyRepeatableProcessing), send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)])),
        set(fld(this, f_fontHeight), 0),
        set(fld(this, f_repaintBehavior), scall('JcRepaintBehavior', jm_getInstance, [])),
        set(fld(this, f_foregroundBasicColor), l_foregroundBasicColor),
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor),
        set(fld(this, f_foregroundColor), send(fld(this, f_foregroundBasicColor), jm_intValue, [])),
        set(fld(this, f_backgroundColor), send(fld(this, f_backgroundBasicColor), jm_intValue, [])),
        do(send(this, jm_initCommands, [l_cmdListener])),
        if(ne(l_cmdListener, sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER')), [
            try([
                do(send(this, jm_initMenu, [])),
                do(send(fld(this, f_repaintProcessor), jm_process, []))], [c(['JcException'], l_e, [
                throw(new('JcRuntimeException', []))])], none)], [])]).

    
jmethod('JcGameCommandCanvas', i, jm_updateMeasurement, [l_graphics],
    [nop,
        try([
            local(l_font, send(l_graphics, jm_getFont, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_append, [fld(fld(this, f_canvasStrings), f_FD_WIDTH)]), jm_appendint, [scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font])]), jm_append, [fld(fld(this, f_canvasStrings), f_FD_HEIGHT)]), jm_appendint, [send(l_font, jm_getHeight, [])]), jm_toString, []), this, fld(fld(this, f_canvasStrings), f_UPDATE_MEASUREMENT)])),
            set(fld(this, f_fontHeight), send(l_font, jm_getHeight, [])),
            local(l_rectangle, send(this, jm_createRectangle, [send(fld(this, f_menuForm), jm_size, [])])),
            do(send(fld(this, f_menuForm), jm_init, [l_rectangle, fld(scall('JcFormTypeFactory', jm_getInstance, []), f_VERTICAL_CENTER_FORM)])),
            do(send(this, jm_update, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT), l_e]))])], none),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcGameCommandCanvas', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcGameCommandCanvas', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_append, [send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT)])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcGameCommandCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcGameCommandCanvas', i, jm_initMenu, [],
    [nop,
        local(l_form, send(this, jm_createForm, [])),
        set(fld(this, f_menuForm), l_form),
        if(ne(l_form, scall('JcScrollSelectionFormNoneFactory', jm_getInstance, [])), [
            do(send(this, jm_setMenuInputProcessor, [new('JcImmediateCommandFormInputProcessor', [new('JcBasicArrayListD', []), neg(i, 1), this, l_form])])),
            set(fld(this, f_menuPaintable), new('JcFormPaintable', [l_form]))], []),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

    
jmethod('JcGameCommandCanvas', i, jm_createForm, [],
    [nop,
        local(l_items, send(new('JcCommandTextItemArrayFactory', [new('JcAllCommandsVisitor', [])]), jm_getInstance, [send(this, jm_getCommandStack, []), fld(this, f_backgroundBasicColor), fld(this, f_foregroundBasicColor)])),
        local(l_rectangle, send(this, jm_createRectangle, [alen(l_items)])),
        ret(scall('JcCommandCurrentSelectionFormFactory', jm_getInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_items, l_rectangle, fld(scall('JcFormTypeFactory', jm_getInstance, []), f_VERTICAL_CENTER_FORM), 15, false, fld(this, f_backgroundBasicColor), fld(this, f_foregroundBasicColor)]))]).

    
jmethod('JcGameCommandCanvas', i, jm_createRectangle, [l_size],
    [nop,
        local(l_height, bin(i, mul, l_size, fld(this, f_fontHeight))),
        local(l_startY, bin(i, sub, bin(i, div, bin(i, mul, send(fld(this, f_displayInfo), jm_getLastHeight, []), 2), 3), l_height)),
        local(l_pointFactory, scall('JcPointFactory', jm_getInstance, [])),
        local(l_rectangle, new('JcRectangle', [send(l_pointFactory, jm_createXY, [30, l_startY]), bin(i, sub, send(fld(this, f_displayInfo), jm_getLastWidth, []), 30), l_startY])),
        ret(l_rectangle)]).

    
jmethod('JcGameCommandCanvas', i, jm_open, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "open"])),
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_addListenerInterface, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_addListener, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcGameCommandCanvas', i, jm_close, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CLOSE)])),
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_removeListener, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_removeListener, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_removeListener, [this]))]).

    
jmethod('JcGameCommandCanvas', i, jm_update, [],
    [nop,
        do(send(fld(this, f_repaintProcessor), jm_process, []))]).

    
jmethod('JcGameCommandCanvas', i, jm_getSourceId, [],
    [nop,
        ret(sf('JcGameCommandCanvas', 'id'))]).

    
jmethod('JcGameCommandCanvas', i, jm_keyPressed, [l_keyCode],
    [nop,
        do(send(this, jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameCommandCanvas', i, jm_keyReleased, [l_keyCode],
    [nop,
        do(send(this, jm_keyReleasedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameCommandCanvas', i, jm_keyRepeated, [l_keyCode],
    [nop,
        do(send(this, jm_keyRepeatedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameCommandCanvas', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_KEY_PRESSED)])),
        do(send(this, jm_addGameKeyEvent, [l_keyCode, 0, false]))]).

    
jmethod('JcGameCommandCanvas', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(this, jm_removeGameKeyEvent, [l_keyCode, l_deviceId, false]))]).

    
jmethod('JcGameCommandCanvas', i, jm_keyRepeatedByDevice, [l_keyCode, l_deviceId],
    [nop,
        if(fld(this, f_isSingleKeyRepeatableProcessing), [
            do(send(this, jm_addGameKeyEvent, [l_keyCode, l_deviceId, true]))], [])]).

    
jmethod('JcGameCommandCanvas', i, jm_addGameKeyEvent, [l_keyCode, l_deviceId, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            if(ne(l_gameKey, fld(fld(this, f_gameKeyFactory), f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey])),
                do(send(fld(this, f_downGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                do(send(send(fld(this, f_downGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcGameCommandCanvas', i, jm_removeGameKeyEvent, [l_keyCode, l_deviceId, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            if(ne(l_gameKey, fld(fld(this, f_gameKeyFactory), f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey])),
                do(send(fld(this, f_upGameKeyEventHandler), jm_fireEvent, [l_gameKeyEvent])),
                do(send(send(fld(this, f_upGameKeyEventHandler), jm_getInstanceForDevice, [l_deviceId]), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcGameCommandCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcMyCanvas', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_menuPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_repaintBehavior), jm_repaint, [this]))]).

    
jmethod('JcGameCommandCanvas', i, jm_setMenuInputProcessor, [l_menuInputProcessor],
    [nop,
        set(fld(this, f_menuInputProcessor), l_menuInputProcessor)]).

    
jmethod('JcGameCommandCanvas', i, jm_getMenuInputProcessor, [],
    [nop,
        ret(fld(this, f_menuInputProcessor))]).

