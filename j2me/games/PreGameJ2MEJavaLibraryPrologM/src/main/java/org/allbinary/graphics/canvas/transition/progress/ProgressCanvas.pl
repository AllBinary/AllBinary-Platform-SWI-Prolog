% Generated Code Do Not Modify

jclass('JcProgressCanvas', 'JcRunnableCanvas', ['JcPaintableInterface', 'JcUpdateMyFontInterface'], [f_hasPainted = false, f_backgroundBasicColor = null, f_GAUGE_PAINTABLE = null, f_maxValue = 0.0, f_gauge = null, f_TEXT = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_allbinaryMidlet = null, f_value = 0.0, f_text = null, f_background = false, f_paintable = null, f_inProgress = false, f_IN_GAME_PROCESSOR = null, f_inGameProcessor = null, f_progressEndListener = null, f_backgroundLabel = null, f_START_BACKGROUND = null, f_ADD_PORTION = null, f_ADD_EARLY_PORTION = null], [], 'org.allbinary.graphics.canvas.transition.progress', class).

jmethod('JcProgressCanvas', s, jclinit, [],
    [nop,
        do(scall('JcRunnableCanvas', jclinit, []))]).

    
jmethod('JcProgressCanvas', s, jnew, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [ret(alloc('JcProgressCanvas', jinit_JcProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor], false))]).

jmethod('JcProgressCanvas', i, jinit_JcProgressCanvas, [l_title, l_backgroundBasicColor, l_foregroundBasicColor],
    [nop,
        do(nv(this, 'JcRunnableCanvas', jinit_JcRunnableCanvas, [sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER'), fld(scall('JcCanvasStrings', jm_getInstance, []), f_EMPTY_CHILD_NAME_LIST), false])),
        set(fld(this, f_GAUGE_PAINTABLE), new('JcProgressPaintable', [this])),
        set(fld(this, f_maxValue), 100.0),
        set(fld(this, f_TEXT), fld(fld(this, f_commonStrings), f_LOADING)),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_allbinaryMidlet), scall('JcAllBinaryMidlet', jm_getNullInstance, [])),
        set(fld(this, f_text), fld(this, f_TEXT)),
        set(fld(this, f_background), true),
        set(fld(this, f_paintable), fld(this, f_GAUGE_PAINTABLE)),
        set(fld(this, f_inProgress), false),
        set(fld(this, f_IN_GAME_PROCESSOR), anon(1, 'JcAnon_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1', 'JcProcessor', [], [m(jm_process, [], [nop,
            do(send(fld(ja(1), f_pathFindingThreadPool), jm_runAPriorityTask, []))])], [f_pathFindingThreadPool = scall('JcPathFindingThreadPool', jm_getInstance, [])])),
        set(fld(this, f_inGameProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_progressEndListener), sf('JcProgressEndListener', 'instance')),
        set(fld(this, f_backgroundLabel), "Background AI Game Loading..."),
        set(fld(this, f_START_BACKGROUND), "startBackground"),
        set(fld(this, f_ADD_PORTION), "addPortion"),
        set(fld(this, f_ADD_EARLY_PORTION), "addEarlyPortion"),
        set(fld(this, f_backgroundBasicColor), l_backgroundBasicColor),
        set(fld(this, f_gauge), new('JcABCustomGaugeItem', [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), conv(i, fld(this, f_maxValue)), 0, l_backgroundBasicColor, l_foregroundBasicColor]))]).

    
jmethod('JcProgressCanvas', i, jm_updateMeasurement, [l_graphics],
    [nop,
        local(l_font, send(l_graphics, jm_getFont, [])),
        do(send(fld(this, f_gauge), jm_setHeight, [bin(i, add, send(l_font, jm_getHeight, []), 2)])),
        set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))]).

    
jmethod('JcProgressCanvas', i, jm_init, [l_gameMidlet],
    [nop,
        set(fld(this, f_allbinaryMidlet), l_gameMidlet)]).

    
jmethod('JcProgressCanvas', i, jm_update, [l_graphics],
    [nop]).

    
jmethod('JcProgressCanvas', i, jm_initCommands, [l_cmdListener],
    [nop]).

    
jmethod('JcProgressCanvas', i, jm_getMaxValue, [],
    [nop,
        ret(fld(this, f_maxValue))]).

    
jmethod('JcProgressCanvas', i, jm_start, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_START_METHOD_NAME)])),
        do(send(this, jm_setBackground, [true])),
        do(send(fld(this, f_gauge), jm_setHeight, [30])),
        do(send(fld(this, f_gauge), jm_setLabel, [fld(fld(this, f_commonStrings), f_PLEASE_WAIT)])),
        do(send(this, jm_setText, [fld(this, f_TEXT)])),
        do(send(this, jm_setValue, [0])),
        set(fld(this, f_inGameProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_paintable), fld(this, f_GAUGE_PAINTABLE)),
        set(fld(this, f_inProgress), true)]).

    
jmethod('JcProgressCanvas', i, jm_startBackground, [l_background],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_START_BACKGROUND)])),
        do(send(this, jm_setBackground, [l_background])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        do(send(fld(this, f_gauge), jm_setLabel, [fld(this, f_backgroundLabel)])),
        do(send(this, jm_setText, [fld(this, f_TEXT)])),
        do(send(this, jm_setValue, [0])),
        set(fld(this, f_inGameProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_paintable), fld(this, f_GAUGE_PAINTABLE))]).

    
jmethod('JcProgressCanvas', i, jm_endActual, [],
    [nop,
        do(send(fld(this, f_allbinaryMidlet), jm_commandAction, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_SHOW_GAME_CANVAS), sf('JcNullCanvas', 'NULL_CANVAS')])),
        set(fld(this, f_inProgress), false),
        do(send(this, jm_inGame, []))]).

    
jmethod('JcProgressCanvas', i, jm_inGame, [],
    [nop,
        do(send(fld(this, f_progressEndListener), jm_onEndEvent, [])),
        set(fld(this, f_inGameProcessor), fld(this, f_IN_GAME_PROCESSOR))]).

    
jmethod('JcProgressCanvas', i, jm_end, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_END_METHOD_NAME)])),
        do(send(fld(this, f_gauge), jm_setValue, [send(this, jm_getMaxValue, [])])),
        do(send(this, jm_endActual, [])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, []))]).

    
jmethod('JcProgressCanvas', i, jm_endFromInitialLazyLoadingComplete, [],
    [nop,
        do(send(fld(this, f_progressEndListener), jm_onEndEvent, [])),
        do(send(fld(this, f_gauge), jm_setValue, [send(this, jm_getMaxValue, [])])),
        set(fld(this, f_inGameProcessor), fld(this, f_IN_GAME_PROCESSOR))]).

    
jmethod('JcProgressCanvas', i, jm_isInGame, [],
    [nop,
        if(eq(fld(this, f_inGameProcessor), fld(this, f_IN_GAME_PROCESSOR)), [
            ret(true)], []),
        ret(false)]).

    
jmethod('JcProgressCanvas', i, jm_endIfPaintedSinceStart, [],
    [nop]).

    
jmethod('JcProgressCanvas', i, jm_addEarlyPortion, [l_value, l_text, l_index],
    [nop,
        do(send(this, jm_setText, [send(send(send(new('JcStringMaker', []), jm_append, [l_text]), jm_append, [send(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [l_index]), jm_toString, [])]), jm_toString, [])])),
        do(send(fld(this, f_gauge), jm_setValue, [bin(d, add, send(fld(this, f_gauge), jm_getValue, []), bin(d, div, send(this, jm_getMaxValue, []), conv(d, l_value)))]))]).

    
jmethod('JcProgressCanvas', i, jm_addPortion, [l_value, l_text, l_index],
    [nop,
        do(send(this, jm_setText, [send(send(send(new('JcStringMaker', []), jm_append, [l_text]), jm_append, [send(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_getAt, [l_index]), jm_toString, [])]), jm_toString, [])])),
        do(scall('JcPreLogUtil', jm_put, [fld(this, f_text), this, fld(this, f_ADD_PORTION)])),
        do(send(fld(this, f_gauge), jm_setValue, [bin(d, add, send(fld(this, f_gauge), jm_getValue, []), bin(d, div, send(this, jm_getMaxValue, []), conv(d, l_value)))]))]).

    
jmethod('JcProgressCanvas', i, jm_addNormalPortion, [l_value, l_text],
    [nop,
        if(ne(fld(this, f_text), l_text), [
            do(scall('JcPreLogUtil', jm_put, [l_text, this, fld(this, f_ADD_PORTION)]))], []),
        do(send(this, jm_setText, [l_text])),
        do(send(fld(this, f_gauge), jm_setValue, [bin(d, add, send(fld(this, f_gauge), jm_getValue, []), bin(d, div, send(this, jm_getMaxValue, []), conv(d, l_value)))]))]).

    
jmethod('JcProgressCanvas', i, jm_setValue, [l_value],
    [nop,
        set(fld(this, f_value), conv(d, l_value)),
        do(send(fld(this, f_gauge), jm_setValue, [conv(d, l_value)]))]).

    
jmethod('JcProgressCanvas', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_paintable), jm_paint, [l_graphics]))]).

    
jmethod('JcProgressCanvas', i, jm_paint2, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(l_graphics, jm_setColor, [send(fld(this, f_backgroundBasicColor), jm_intValue, [])])),
        do(send(l_graphics, jm_fillRect, [0, 0, send(fld(this, f_displayInfo), jm_getLastWidth, []), send(fld(this, f_displayInfo), jm_getLastHeight, [])])),
        do(send(fld(this, f_gauge), jm_paintXY, [l_graphics, 0, 0])),
        set(fld(this, f_hasPainted), true)]).

    
jmethod('JcProgressCanvas', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcProgressCanvas', i, jm_getValue, [],
    [nop,
        ret(fld(this, f_value))]).

    
jmethod('JcProgressCanvas', i, jm_setText, [l_text],
    [nop,
        set(fld(this, f_text), l_text)]).

    
jmethod('JcProgressCanvas', i, jm_getText, [],
    [nop,
        ret(fld(this, f_text))]).

    
jmethod('JcProgressCanvas', i, jm_setBackground, [l_background],
    [nop,
        set(fld(this, f_background), l_background)]).

    
jmethod('JcProgressCanvas', i, jm_isBackground, [],
    [nop,
        ret(fld(this, f_background))]).

jclass('JcAnon_org_allbinary_graphics_canvas_transition_progress_ProgressCanvas_1', 'JcProcessor', [], [jcap = [], f_pathFindingThreadPool = null], [], 'org.allbinary.graphics.canvas.transition.progress', anonymous).

