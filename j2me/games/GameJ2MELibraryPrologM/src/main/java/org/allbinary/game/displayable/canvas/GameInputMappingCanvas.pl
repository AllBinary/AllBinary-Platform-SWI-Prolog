% Generated Code Do Not Modify

jclass('JcGameInputMappingCanvas', 'JcGameCommandCanvas', ['JcInputMappingInterface'], [f_paintable = null, f_helpPaintable = null, f_colorFillPaintable = null, f_inputMapping = null, f_NONE = null, f_abeClientInformation = null, f_selectedGameKey = null, f_selectedInput = null, f_inputFactory = null], ['NAME' = null, 'DISPLAY' = null, 'DEFAULT' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcGameInputMappingCanvas', s, jclinit, [],
    [nop,
        do(scall('JcGameCommandCanvas', jclinit, [])),
        set(sf('JcGameInputMappingCanvas', 'NAME'), "GameInputMappingCanvas"),
        set(sf('JcGameInputMappingCanvas', 'DISPLAY'), new('JcCommand', ["Controls", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 2])),
        set(sf('JcGameInputMappingCanvas', 'DEFAULT'), new('JcCommand', ["Default", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), sf('JcCommand', 'SCREEN'), 2]))]).

    
jmethod('JcGameInputMappingCanvas', s, jnew, [l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager, l_helpPaintable],
    [ret(alloc('JcGameInputMappingCanvas', jinit_JcGameInputMappingCanvas, [l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager, l_helpPaintable], false))]).

jmethod('JcGameInputMappingCanvas', i, jinit_JcGameInputMappingCanvas, [l_abeClientInformation, l_commandListener, l_allBinaryGameLayerManager, l_helpPaintable],
    [nop,
        do(nv(this, 'JcGameCommandCanvas', jinit_JcGameCommandCanvas, [l_commandListener, sf('JcGameInputMappingCanvas', 'NAME'), send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), send(l_allBinaryGameLayerManager, jm_getForegroundBasicColor, [])])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_selectedGameKey), fld(this, f_NONE)),
        set(fld(this, f_selectedInput), fld(this, f_NONE)),
        set(fld(this, f_inputFactory), scall('JcInputFactory', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        if(eq(l_helpPaintable, null), [
            throw(new('JcException', ["Help Paintable Exception"]))], []),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        set(fld(this, f_helpPaintable), l_helpPaintable),
        set(fld(this, f_inputMapping), send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, [])),
        set(fld(this, f_paintable), new('JcProcessPaintable', [])),
        set(fld(this, f_colorFillPaintable), send(scall('JcColorFillPaintableFactory', jm_getInstance, []), jm_getInstance, [send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), false]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_close, [],
    [nop,
        do(sup(this, 'JcGameCommandCanvas', jm_close, [])),
        do(send(fld(this, f_paintable), jm_process, [])),
        set(fld(this, f_selectedGameKey), fld(this, f_NONE)),
        set(fld(this, f_selectedInput), fld(this, f_NONE)),
        do(send(this, jm_update, []))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_addCommand, [sf('JcGameInputMappingCanvas', 'DEFAULT')])),
        do(send(this, jm_addCommand, [sf('JcGameInputMappingInstructionsCanvas', 'DISPLAY')])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_keyPressed, [l_keyCode],
    [nop,
        do(send(this, jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_keyReleased, [l_keyCode],
    [nop,
        do(send(this, jm_keyReleasedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_keyRepeated, [l_keyCode],
    [nop,
        do(send(this, jm_keyRepeatedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(this, jm_addGameKey, [l_keyCode, false])),
        do(sup(this, 'JcGameCommandCanvas', jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_addGameKey, [l_keyCode, l_repeated],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Raw Device Key Code: "]), jm_append, [scall('JcInteger', jm_toHexString, [l_keyCode])]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT)])),
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            local(l_input, send(fld(this, f_inputFactory), jm_getInstanceById, [l_keyCode])),
            do(send(this, jm_processInputMapping, [l_gameKey, l_input]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcGameInputMappingCanvas', i, jm_processInputMapping, [l_gameKey, l_input],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Start Passed GameKey: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_gameKey])])),
        do(send(l_stringBuffer, jm_append, [" Input: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_input])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, fld(fld(this, f_commonStrings), f_PROCESS)])),
        if(ne(fld(this, f_selectedGameKey), fld(this, f_NONE)), [
            do(send(this, jm_gameActionCrud, [l_gameKey, l_input]))], [
            do(send(this, jm_setSelectedAction, [l_gameKey]))])]).

    
jmethod('JcGameInputMappingCanvas', i, jm_setSelectedAction, [l_gameKey],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Selected GameKey: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_gameKey])]), jm_toString, []), this, "setSelectedAction"])),
        set(fld(this, f_selectedGameKey), l_gameKey),
        set(fld(this, f_selectedInput), fld(this, f_NONE)),
        do(send(fld(this, f_helpPaintable), jm_update, [fld(this, f_selectedGameKey), fld(this, f_selectedInput)])),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_gameActionCrud, [l_gameKey, l_input],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["Start GameKey: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_selectedGameKey)])])),
        do(send(l_stringBuffer, jm_append, [" Input: "])),
        do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_selectedInput)])])),
        do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, "gameActionCrud"])),
        if(eq(fld(this, f_selectedInput), fld(this, f_NONE)), [
            local(l_list, send(send(fld(this, f_inputMapping), jm_getInputMapping, []), jm_getMappedInput, [fld(this, f_selectedGameKey)])),
            local(l_isInputAlreadyMappedToSelectedAction, send(l_list, jm_contains, [l_input])),
            if(l_isInputAlreadyMappedToSelectedAction, [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Already Mapped Input: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_input])]), jm_toString, []), this, "gameActionCrud"])),
                set(fld(this, f_selectedInput), l_input),
                do(send(fld(this, f_helpPaintable), jm_update, [fld(this, f_selectedGameKey), fld(this, f_selectedInput)])),
                do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))], [
                do(send(this, jm_addNewMapping, [l_gameKey, l_input]))])], [
            if(send(fld(this, f_inputMapping), jm_isDelete, [l_input]), [
            do(send(this, jm_deleteCurrentMapping, []))], [
            do(send(this, jm_setSelectedAction, [l_gameKey]))])])]).

    
jmethod('JcGameInputMappingCanvas', i, jm_addNewMapping, [l_gameKey, l_input],
    [nop,
        local(l_METHOD_NAME, "addNewMapping"),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, l_METHOD_NAME])),
        local(l_isInputAlreadyMapped, send(send(fld(this, f_inputMapping), jm_getInputMapping, []), jm_isMapped, [l_input])),
        if(and(not(l_isInputAlreadyMapped), not(send(fld(this, f_inputMapping), jm_isSystemInput, [l_input]))), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Add Key Mapping : GameKey: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_selectedGameKey)])])),
            do(send(l_stringBuffer, jm_append, [" Input: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_selectedInput)])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
            do(send(send(fld(this, f_inputMapping), jm_getInputMapping, []), jm_add, [fld(this, f_selectedGameKey), l_input])),
            set(fld(this, f_selectedInput), l_input),
            do(send(this, jm_update, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Unable to add Mapping since one already exists or is MENU, HOME, or BACK key and setting selected action to what it is already mapped to", this, l_METHOD_NAME])),
            do(send(this, jm_setSelectedAction, [l_gameKey]))])]).

    
jmethod('JcGameInputMappingCanvas', i, jm_deleteCurrentMapping, [],
    [nop,
        local(l_METHOD_NAME, "deleteCurrentMapping"),
        local(l_list, send(send(fld(this, f_inputMapping), jm_getInputMapping, []), jm_getMappedInput, [fld(this, f_selectedGameKey)])),
        if(cmp(gt, send(l_list, jm_size, []), 1), [
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, ["Start GameKey: "])),
            do(send(l_stringBuffer, jm_append, ["Remove Key Mapping: GameKey: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_selectedGameKey)])])),
            do(send(l_stringBuffer, jm_append, [" Input: "])),
            do(send(l_stringBuffer, jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_selectedInput)])])),
            do(send(fld(this, f_logUtil), jm_putF, [send(l_stringBuffer, jm_toString, []), this, l_METHOD_NAME])),
            do(send(send(fld(this, f_inputMapping), jm_getInputMapping, []), jm_remove, [fld(this, f_selectedGameKey), fld(this, f_selectedInput)])),
            set(fld(this, f_selectedInput), fld(this, f_NONE)),
            do(send(this, jm_update, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Can't Remove Last Key Mapping", this, l_METHOD_NAME]))])]).

    
jmethod('JcGameInputMappingCanvas', i, jm_setDefault, [],
    [nop,
        do(send(fld(this, f_inputMapping), jm_setDefault, [fld(this, f_abeClientInformation)])),
        do(send(fld(this, f_helpPaintable), jm_update, [fld(this, f_NONE), fld(this, f_NONE)])),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_update, [],
    [nop,
        do(send(fld(this, f_inputMapping), jm_update, [fld(this, f_abeClientInformation)])),
        do(send(fld(this, f_helpPaintable), jm_update, [fld(this, f_selectedGameKey), fld(this, f_selectedInput)])),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

    
jmethod('JcGameInputMappingCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_colorFillPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_helpPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_paintable), jm_paint, [l_graphics])),
        do(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))]).

