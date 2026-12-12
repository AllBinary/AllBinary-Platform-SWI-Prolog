% Generated Code Do Not Modify

jclass('JcMyCanvas', 'JcCanvas', ['JcDisplayableInterface', 'JcMyCommandInterface'], [f_logUtil = null, f_commonStrings = null, f_canvasStrings = null, f_stringUtil = null, f_displayInfo = null, f_name = null, f_childNameList = null, f_commandStack = null, f_commandListener = null, f_paused = false, f_touchME = null], [], 'org.allbinary.graphics.displayable', class).

jmethod('JcMyCanvas', s, jclinit, [],
    [nop,
        do(scall('JcCanvas', jclinit, []))]).

    
jmethod('JcMyCanvas', s, jnew, [l_name, l_childNameList],
    [ret(alloc('JcMyCanvas', jinit_JcMyCanvas, [l_name, l_childNameList], false))]).

jmethod('JcMyCanvas', i, jinit_JcMyCanvas, [l_name, l_childNameList],
    [nop,
        do(nv(this, 'JcCanvas', jinit_JcCanvas, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_canvasStrings), scall('JcCanvasStrings', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_displayInfo), scall('JcDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_commandListener), sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER')),
        set(fld(this, f_touchME), new('JcTouchJ2ME', [])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_CONSTRUCTOR), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        do(send(fld(this, f_displayInfo), jm_update, [this, fld(fld(this, f_canvasStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_name), l_name),
        set(fld(this, f_childNameList), l_childNameList),
        set(fld(this, f_commandStack), send(scall('JcStdUtil', jm_getInstance, []), jm_createStack, []))]).

    
jmethod('JcMyCanvas', i, jm_getWidth, [],
    [nop,
        ret(sup(this, 'JcCanvas', jm_getWidth, []))]).

    
jmethod('JcMyCanvas', i, jm_getHeight, [],
    [nop,
        ret(sup(this, 'JcCanvas', jm_getHeight, []))]).

    
jmethod('JcMyCanvas', i, jm_setFullScreenMode, [l_mode],
    [nop,
        do(sup(this, 'JcCanvas', jm_setFullScreenMode, [l_mode])),
        do(send(fld(this, f_displayInfo), jm_update, [this, fld(fld(this, f_canvasStrings), f_SET_FULL_SCREEN_MODE)]))]).

    
jmethod('JcMyCanvas', i, jm_sizeChanged, [l_w, l_h],
    [nop,
        do(send(fld(this, f_displayInfo), jm_update, [this, fld(fld(this, f_canvasStrings), f_SIZE_CHANGED)]))]).

    
jmethod('JcMyCanvas', i, jm_getCommandStack, [],
    [nop,
        ret(fld(this, f_commandStack))]).

    
jmethod('JcMyCanvas', i, jm_isCommand, [l_command],
    [nop,
        ret(send(fld(this, f_commandStack), jm_contains, [l_command]))]).

    
jmethod('JcMyCanvas', i, jm_addCommand, [l_command],
    [nop,
        if(not(send(fld(this, f_commandStack), jm_contains, [l_command])), [
            do(send(fld(this, f_commandStack), jm_push, [l_command])),
            do(sup(this, 'JcCanvas', jm_addCommand, [l_command]))], [])]).

    
jmethod('JcMyCanvas', i, jm_removeCommand, [l_command],
    [nop,
        do(send(fld(this, f_commandStack), jm_removeElement, [l_command])),
        do(sup(this, 'JcCanvas', jm_removeCommand, [l_command]))]).

    
jmethod('JcMyCanvas', i, jm_removeAllCommands, [],
    [nop,
        local(l_size, send(fld(this, f_commandStack), jm_size, [])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(sup(this, 'JcCanvas', jm_removeCommand, [send(fld(this, f_commandStack), jm_pop, [])]))])]).

    
jmethod('JcMyCanvas', i, jm_setCommandListener, [l_l],
    [nop,
        do(sup(this, 'JcCanvas', jm_setCommandListener, [l_l])),
        set(fld(this, f_commandListener), l_l)]).

    
jmethod('JcMyCanvas', i, jm_getCustomCommandListener, [],
    [nop,
        ret(fld(this, f_commandListener))]).

    
jmethod('JcMyCanvas', i, jm_isPaused, [],
    [nop,
        ret(fld(this, f_paused))]).

    
jmethod('JcMyCanvas', i, jm_removePauseCommand, [],
    [nop,
        do(send(this, jm_removeCommand, [fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_PAUSE_COMMAND)]))]).

    
jmethod('JcMyCanvas', i, jm_pause, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_canvasStrings), f_PAUSE)])),
        do(send(this, jm_removePauseCommand, [])),
        do(send(this, jm_addCommand, [fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_RESUME_COMMAND)])),
        do(send(this, jm_setPaused, [true]))]).

    
jmethod('JcMyCanvas', i, jm_unPause, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_canvasStrings), f_UN_PAUSE)])),
        do(send(this, jm_removeCommand, [fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_RESUME_COMMAND)])),
        do(send(this, jm_addCommand, [fld(scall('JcMyCommandsFactory', jm_getInstance, []), f_PAUSE_COMMAND)])),
        do(send(this, jm_setPaused, [false]))]).

    
jmethod('JcMyCanvas', i, jm_process, [],
    [nop,
        do(send(fld(this, f_displayInfo), jm_process, []))]).

    
jmethod('JcMyCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcCanvas', jm_paint, [l_graphics]))], [])]).

    
jmethod('JcMyCanvas', i, jm_draw, [l_graphics],
    [nop]).

    
jmethod('JcMyCanvas', i, jm_hasChild, [l_displayable],
    [nop,
        ret(send(fld(this, f_childNameList), jm_contains, [fld(l_displayable, f_name)]))]).

    
jmethod('JcMyCanvas', i, jm_destroy, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Destroyed MyCanvas", this, "destroy"]))]).

    
jmethod('JcMyCanvas', i, jm_setPaused, [l_isPaused],
    [nop,
        set(fld(this, f_paused), l_isPaused)]).

    
jmethod('JcMyCanvas', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop]).

    
jmethod('JcMyCanvas', i, jm_keyRepeatedByDevice, [l_keyCode, l_deviceId],
    [nop]).

    
jmethod('JcMyCanvas', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [nop]).

    
jmethod('JcMyCanvas', i, jm_pointerDragged, [l_x, l_y],
    [nop,
        do(send(fld(this, f_touchME), jm_pointerDragged, [l_x, l_y]))]).

    
jmethod('JcMyCanvas', i, jm_pointerPressed, [l_x, l_y],
    [nop,
        do(send(fld(this, f_touchME), jm_pointerPressed, [l_x, l_y]))]).

    
jmethod('JcMyCanvas', i, jm_pointerReleased, [l_x, l_y],
    [nop,
        do(send(fld(this, f_touchME), jm_pointerReleased, [l_x, l_y]))]).

    
jmethod('JcMyCanvas', i, jm_nextSong, [l_nextSongSound, l_leftVolume, l_rightVolume],
    [nop]).

