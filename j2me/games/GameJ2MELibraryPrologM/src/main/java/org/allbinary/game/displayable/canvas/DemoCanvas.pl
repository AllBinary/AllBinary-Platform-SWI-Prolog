% Generated Code Do Not Modify

jclass('JcDemoCanvas', 'JcRunnableCanvas', ['JcGameCanvasRunnableInterface', 'JcMenuListener', 'JcDisplayChangeEventListener', 'JcDemoPaintableInterface'], [f_basicColorFactory = null, f_myCommandsFactory = null, f_gameAdStateFactory = null, f_gameInputStrings = null, f_gameStateFactory = null, f_threadFactoryUtil = null, f_formUtil = null, f_fullscreenPaintable = null, f_basicGameDemoPaintable = null, f_specialAnimationInterface = null, f_paintedSpecialAnimationInterface = null, f_fullScreenUtil = null, f_gameCanvas = null, f_highScoresHelper = null, f_realHighScoresPaintable = null, f_highScoresPaintable = null, f_state = 0, f_canvasThread = null, f_timeDelayHelper = null, f_basicColor = null, f_abeClientInformation = null, f_highScoresFactoryInterface = null, f_menuInputProcessor = null, f_menuForm = null, f_gameInitializationInterfaceFactoryInterface = null, f_initialized = false, f_demoGameRunnable = null, f_defaultPaintableInterface = null, f_paintableInterface = null, f_overlayPaintable = null, f_progressPaintable = null, f_tempWait = 0, f_inputToGameKeyMapping = null, f_gameRunnable = null, f_isSingleKeyRepeatableProcessing = false, f_NONE = null, f_gameKeyEventFactory = null, f_lastKeyNotMapped = 0, f_SET_STATE = null, f_baseGameStatistics = null], ['id' = 0, 'BOT_GAME_STATS' = null, 'TYPE' = 0], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoCanvas', s, jclinit, [],
    [nop,
        do(scall('JcRunnableCanvas', jclinit, [])),
        set(sf('JcDemoCanvas', 'id'), 0),
        set(sf('JcDemoCanvas', 'BOT_GAME_STATS'), "Bot Game Statistics: "),
        set(sf('JcDemoCanvas', 'TYPE'), 3)]).

    
jmethod('JcDemoCanvas', s, jnew, [l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue],
    [ret(alloc('JcDemoCanvas', jinit_JcDemoCanvas, [l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue], false))]).

jmethod('JcDemoCanvas', i, jinit_JcDemoCanvas, [l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue],
    [nop,
        do(nv(this, 'JcRunnableCanvas', jinit_JcRunnableCanvas, [l_commandListener, fld(scall('JcCurrentDisplayableFactory', jm_getInstance, []), f_DEFAULT_CHILD_NAME_LIST), true])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_myCommandsFactory), scall('JcMyCommandsFactory', jm_getInstance, [])),
        set(fld(this, f_gameAdStateFactory), scall('JcGameAdStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, [])),
        set(fld(this, f_threadFactoryUtil), scall('JcThreadFactoryUtil', jm_getInstance, [])),
        set(fld(this, f_formUtil), scall('JcFormUtil', jm_getInstance, [])),
        set(fld(this, f_fullscreenPaintable), fld(scall('JcFullScreenPaintableFactory', jm_getInstance, []), f_paintable)),
        set(fld(this, f_basicGameDemoPaintable), scall('JcStatePaintableFactory', jm_getInstance, [])),
        set(fld(this, f_specialAnimationInterface), scall('JcSpecialAnimation', jm_getInstance, [])),
        set(fld(this, f_paintedSpecialAnimationInterface), scall('JcSpecialAnimation', jm_getInstance, [])),
        set(fld(this, f_fullScreenUtil), scall('JcFullScreenUtil', jm_getInstance, [])),
        set(fld(this, f_gameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])),
        set(fld(this, f_highScoresHelper), new('JcHighScoresHelper', [])),
        set(fld(this, f_realHighScoresPaintable), new('JcHighScoresPaintable', [])),
        set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_state), 0),
        set(fld(this, f_canvasThread), sf('JcNullThread', 'NULL_THREAD')),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [6000])),
        set(fld(this, f_basicColor), fld(fld(this, f_basicColorFactory), f_RED)),
        set(fld(this, f_menuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])),
        set(fld(this, f_menuForm), scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, [])),
        set(fld(this, f_defaultPaintableInterface), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_paintableInterface), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_progressPaintable), scall('JcProgressCanvasFactory', jm_getLazyInstance, [])),
        set(fld(this, f_tempWait), fld(scall('JcNullWaitGameRunnable', jm_getInstance, []), f_WAIT)),
        set(fld(this, f_inputToGameKeyMapping), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])),
        set(fld(this, f_gameRunnable), scall('JcNullWaitGameRunnable', jm_getInstance, [])),
        set(fld(this, f_isSingleKeyRepeatableProcessing), send(scall('JcFeatures', jm_getInstance, []), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_lastKeyNotMapped), neg(i, 1)),
        set(fld(this, f_SET_STATE), "setState"),
        set(fld(this, f_baseGameStatistics), scall('JcGameStatisticsFactory', jm_getInstance, [])),
        set(fld(this, f_abeClientInformation), l_abeClientInformation),
        do(send(this, jm_setWait, [fld(scall('JcNullWaitGameRunnable', jm_getInstance, []), f_WAIT)])),
        set(fld(this, f_gameInitializationInterfaceFactoryInterface), l_gameInitializationInterfaceFactoryInterface),
        do(send(scall('JcGameInitializationUtil', jm_getInstance, []), jm_initDemo, [l_abeClientInformation, this, l_gameInitializationInterfaceFactoryInterface])),
        do(send(scall('JcResizableListenerHandler', jm_getInstance, []), jm_fireEvent, [false])),
        set(fld(this, f_overlayPaintable), l_overlayPaintable),
        set(fld(this, f_highScoresFactoryInterface), l_highScoresFactoryInterface),
        do(send(this, jm_setDefaultPaintableInterface, [l_paintable])),
        do(send(this, jm_setPaintableInterface, [send(this, jm_getDefaultPaintableInterface, [])])),
        if(l_isContinue, [
            do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_CONTINUE_COMMAND)]))], []),
        if(send(scall('JcChangedGameFeatureListener', jm_getInstance, []), jm_isChangedFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_SOUND)]), [
            do(send(this, jm_mediaInit, []))], []),
        set(fld(this, f_demoGameRunnable), new('JcDemoGameStartupRunnable', [this])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcDemoCanvas', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcDemoCanvas', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonLabels), f_START_LABEL)]), jm_append, [send(fld(this, f_displayInfo), jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT)])),
            local(l_scrollSelectionForm, send(this, jm_getMenuForm, [])),
            if(ne(l_scrollSelectionForm, null), [
                local(l_formType, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
                local(l_rectangle, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
                do(send(l_scrollSelectionForm, jm_init, [l_rectangle, l_formType]))], []),
            do(send(fld(this, f_overlayPaintable), jm_init, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT), l_e]))])], none)]).

    
jmethod('JcDemoCanvas', i, jm_getCustomCommands, [],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        if(scall('JcJ2MEUtil', jm_isHTML, []), [
            local(l_commandArray, arr([fld(l_gameCommandsFactory, f_START_COMMAND), fld(scall('JcHighScoreCommands', jm_getInstance, []), f_DISPLAY), sf('JcGameInputMappingCanvas', 'DISPLAY'), fld(l_gameCommandsFactory, f_DISPLAY_ABOUT)])),
            ret(l_commandArray)], [
            local(l_commandList, new('JcBasicArrayListD', [])),
            do(send(l_commandList, jm_add, [fld(l_gameCommandsFactory, f_START_COMMAND)])),
            local(l_inApplicationPurchaseFactory, scall('JcInApplicationPurchaseFactory', jm_getInstance, [])),
            if(send(l_inApplicationPurchaseFactory, jm_isEnabled, []), [
                local(l_list, send(scall('JcLockableFeatureFactory', jm_getInstance, []), jm_getList, [])),
                if(and(cmp(gt, send(l_list, jm_size, []), 0), not(send(l_inApplicationPurchaseFactory, jm_isPurchased, [send(l_list, jm_get, [0])]))), [
                    do(send(l_commandList, jm_add, [fld(l_gameCommandsFactory, f_BUY_COMMAND)]))], [])], []),
            do(send(l_commandList, jm_add, [fld(scall('JcHighScoreCommands', jm_getInstance, []), f_DISPLAY)])),
            try([
                local(l_isOverScan, send(send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []), jm_isOverScan, [])),
                if(sf('JcSWTUtil', 'isSWT'), [
                    do(send(l_commandList, jm_add, [sf('JcGameInputMappingCanvas', 'DISPLAY')]))], [
                    if(not(l_isOverScan), [
                    do(send(l_commandList, jm_add, [fld(l_gameCommandsFactory, f_DISPLAY_OPTIONS)])),
                    do(send(l_commandList, jm_add, [fld(l_gameCommandsFactory, f_DISPLAY_LOAD_FORM)])),
                    do(send(l_commandList, jm_add, [sf('JcGameInputMappingCanvas', 'DISPLAY')]))], [])])], [c(['JcException'], l_e, [])], none),
            do(send(l_commandList, jm_add, [fld(l_gameCommandsFactory, f_DISPLAY_ABOUT)])),
            local(l_commandArray, send(l_commandList, jm_toArray, [])),
            ret(l_commandArray)])]).

    
jmethod('JcDemoCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        local(l_commandArray, send(this, jm_getCustomCommands, [])),
        local(l_size, alen(l_commandArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_addCommand, [idx(l_commandArray, l_index)]))]),
        do(scall('JcCustomGameMenuUtil', jm_add, [this])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcDemoCanvas', i, jm_initPostPaint, [],
    [nop]).

    
jmethod('JcDemoCanvas', i, jm_mediaInit, [],
    [nop,
        do(scall('JcAllBinaryMediaManager', jm_init, [scall('JcEarlySoundsFactory', jm_getInstance, [])]))]).

    
jmethod('JcDemoCanvas', i, jm_itemStateChanged, [l_item],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcDemoCanvas', i, jm_initMenu, [],
    [nop,
        do(send(this, jm_close, [])),
        local(l_commandTextItemArrayFactory, send(scall('JcDemoLimitedCommandTextItemArrayFactory', jm_getInstance, []), jm_getCommandTextItemArrayFactory, [])),
        local(l_items, send(l_commandTextItemArrayFactory, jm_getInstance, [send(this, jm_getCommandStack, []), fld(fld(this, f_basicColorFactory), f_BLACK), fld(fld(this, f_basicColorFactory), f_WHITE)])),
        local(l_formType, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
        local(l_rectangle, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonLabels), f_START_LABEL)]), jm_append, [send(fld(this, f_displayInfo), jm_toString, [])]), jm_toString, []), this, "initMenu"])),
        local(l_scrollSelectionForm, scall('JcCommandCurrentSelectionFormFactory', jm_getInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_items, l_rectangle, l_formType, 15, true, fld(fld(this, f_basicColorFactory), f_BLACK), fld(fld(this, f_basicColorFactory), f_WHITE)])),
        do(send(this, jm_setMenuForm, [l_scrollSelectionForm])),
        local(l_formType2, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
        local(l_rectangle2, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
        do(send(l_scrollSelectionForm, jm_init, [l_rectangle2, l_formType2])),
        if(ne(send(this, jm_getMenuForm, []), scall('JcScrollSelectionFormNoneFactory', jm_getInstance, [])), [
            do(send(this, jm_setMenuInputProcessor, [new('JcCommandFormInputProcessor', [new('JcBasicArrayListD', []), neg(i, 1), this, send(this, jm_getMenuForm, [])])]))], []),
        do(send(this, jm_open, []))]).

    
jmethod('JcDemoCanvas', i, jm_open, [],
    [nop,
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_addListenerInterface, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_addListener, [send(this, jm_getMenuInputProcessor, [])]))]).

    
jmethod('JcDemoCanvas', i, jm_close, [],
    [nop,
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_removeListener, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_removeListener, [send(this, jm_getMenuInputProcessor, [])]))]).

    
jmethod('JcDemoCanvas', i, jm_getSourceId, [],
    [nop,
        ret(sf('JcDemoCanvas', 'id'))]).

    
jmethod('JcDemoCanvas', i, jm_keyPressed, [l_keyCode],
    [nop,
        do(send(this, jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcDemoCanvas', i, jm_keyReleased, [l_keyCode],
    [nop,
        do(send(this, jm_keyReleasedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcDemoCanvas', i, jm_keyRepeated, [l_keyCode],
    [nop,
        do(send(this, jm_keyRepeatedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcDemoCanvas', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(this, jm_addGameKeyEvent, [l_keyCode, false]))]).

    
jmethod('JcDemoCanvas', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(this, jm_removeGameKeyEvent, [l_keyCode, false]))]).

    
jmethod('JcDemoCanvas', i, jm_keyRepeatedByDevice, [l_keyCode, l_deviceId],
    [nop,
        if(fld(this, f_isSingleKeyRepeatableProcessing), [
            do(send(this, jm_addGameKeyEvent, [l_keyCode, true]))], [])]).

    
jmethod('JcDemoCanvas', i, jm_addGameKeyEvent, [l_keyCode, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            if(ne(l_gameKey, fld(this, f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey])),
                do(send(scall('JcDownGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameKeyEvent]))], [
                if(ne(fld(this, f_lastKeyNotMapped), l_keyCode), [
                    set(fld(this, f_lastKeyNotMapped), l_keyCode),
                    do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT)]))], [])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcDemoCanvas', i, jm_removeGameKeyEvent, [l_keyCode, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            if(ne(l_gameKey, fld(this, f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey])),
                do(send(scall('JcUpGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcDemoCanvas', i, jm_pause, [],
    [nop,
        do(send(this, jm_close, [])),
        do(send(this, jm_setPaused, [true])),
        set(fld(this, f_gameRunnable), scall('JcNullWaitGameRunnable', jm_getInstance, [])),
        do(send(fld(this, f_gameCanvas), jm_pause, []))]).

    
jmethod('JcDemoCanvas', i, jm_unPause, [],
    [nop,
        do(send(this, jm_open, [])),
        do(send(fld(this, f_gameCanvas), jm_unPause, [])),
        set(fld(this, f_gameRunnable), fld(fld(this, f_gameCanvas), f_gameRunnable)),
        do(send(this, jm_setPaused, [false]))]).

    
jmethod('JcDemoCanvas', i, jm_isPausable, [],
    [nop,
        if(eq(send(scall('JcCurrentDisplayableFactory', jm_getInstance, []), jm_getUsedRunnable, []), scall('JcNullWaitGameRunnable', jm_getInstance, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcDemoCanvas', i, jm_isGameOver, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]), jm_append, [" since not a game"]), jm_toString, []), this, "isGameOver"])),
        ret(false)]).

    
jmethod('JcDemoCanvas', i, jm_setLoadStateHashtable, [l_hashtable],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable"]))]).

    
jmethod('JcDemoCanvas', i, jm_getLoadStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable"])),
        ret(fld(fld(this, f_stdUtil), f_NULL_TABLE))]).

    
jmethod('JcDemoCanvas', i, jm_getCurrentStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Trying to save the AI lol", this, "getCurrentStateHashtable"])),
        ret(fld(fld(this, f_stdUtil), f_NULL_TABLE))]).

    
jmethod('JcDemoCanvas', i, jm_setHighScoreSubmitted, [l_isNotUsed],
    [nop]).

    
jmethod('JcDemoCanvas', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_paintableInterface), jm_paint, [l_graphics])),
        do(send(fld(this, f_paintedSpecialAnimationInterface), jm_paintXY, [l_graphics, 0, 0])),
        do(send(fld(this, f_highScoresPaintable), jm_paint, [l_graphics])),
        do(send(send(this, jm_getBasicGameDemoPaintable, []), jm_paint, [l_graphics])),
        do(send(fld(this, f_overlayPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_fullscreenPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_progressPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcDemoCanvas', i, jm_paintThreed, [l_graphics],
    [nop,
        do(send(fld(this, f_paintableInterface), jm_paintThreed, [l_graphics])),
        do(send(fld(this, f_paintedSpecialAnimationInterface), jm_paintThreedXYZ, [l_graphics, 0, 0, 0]))]).

    
jmethod('JcDemoCanvas', i, jm_processGameOver, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Not Implemented since not a game", this, "setGameOver"]))]).

    
jmethod('JcDemoCanvas', i, jm_demoStateChange, [],
    [nop,
        local(l_newState, bin(i, add, fld(this, f_state), 1)),
        if(cmp(gt, l_newState, 2), [
            set(l_newState, 0)], [
            if(eq(l_newState, 2), [
            if(not(send(fld(this, f_highScoresHelper), jm_isAnyHighScores, [])), [
                set(l_newState, 0)], [
                local(l_highScores, send(fld(this, f_highScoresHelper), jm_getNextHighScores, [])),
                if(eq(l_highScores, scall('JcNullHighScoresSingletonFactory', jm_getInstance, [])), [
                    set(l_newState, 0)], [
                    do(send(send(this, jm_getRealHighScoresPaintable, []), jm_setHighScores, [l_highScores]))])])], [])]),
        do(send(this, jm_setState, [l_newState])),
        do(send(this, jm_updateDemoState, []))]).

    
jmethod('JcDemoCanvas', i, jm_updateDemoState, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_createInstance, [fld(this, f_state)]), jm_toString, []), this, fld(this, f_SET_STATE)])),
        do(send(send(this, jm_getBasicGameDemoPaintable, []), jm_setState, [fld(this, f_state)])),
        if(eq(fld(this, f_state), 0), [
            set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
            set(fld(this, f_paintedSpecialAnimationInterface), send(this, jm_getSpecialAnimationInterface, [])),
            if(and(not(send(fld(this, f_demoGameRunnable), jm_isRunning, [])), send(fld(this, f_gameCanvas), jm_isInitialized, [])), [
                do(send(send(this, jm_getSpecialAnimationInterface, []), jm_reset, []))], [])], [
            if(eq(fld(this, f_state), 1), [
            set(fld(this, f_paintedSpecialAnimationInterface), scall('JcSpecialAnimation', jm_getInstance, []))], [
            if(eq(fld(this, f_state), 2), [
            set(fld(this, f_highScoresPaintable), send(this, jm_getRealHighScoresPaintable, []))], [])])]),
        local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
        do(send(l_gameAdState, jm_processPageAdState, []))]).

    
jmethod('JcDemoCanvas', i, jm_getNextRandom, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcDemoCanvas', i, jm_createGameLayerManager, [l_randomValue],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcDemoCanvas', i, jm_createRunnable, [l_randomLevel],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcDemoCanvas', i, jm_create, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_commonStrings), f_START), this, "create"])),
        set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        local(l_randomLevel, send(this, jm_getNextRandom, [])),
        set(fld(this, f_gameCanvas), send(this, jm_createRunnable, [l_randomLevel])),
        set(fld(this, f_basicColor), send(send(fld(this, f_gameCanvas), jm_getLayerManager, []), jm_getForegroundBasicColor, [])),
        do(send(send(this, jm_getRealHighScoresPaintable, []), jm_setBasicColorP, [fld(this, f_basicColor)])),
        do(send(fld(this, f_gameCanvas), jm_setGameCanvasStartListener, [this])),
        local(l_gameInfo, send(send(fld(this, f_gameCanvas), jm_getLayerManager, []), jm_getGameInfo, [])),
        do(send(send(this, jm_getHighScoresFactoryInterface, []), jm_fetchHighScores, [l_gameInfo, fld(this, f_highScoresHelper)]))]).

    
jmethod('JcDemoCanvas', i, jm_start, [],
    [nop,
        local(l_gameCanvas, fld(this, f_gameCanvas)),
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, ["Game Thread in DemoCanvas: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_gameCanvas])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_START)])),
        set(fld(this, f_canvasThread), send(fld(this, f_threadFactoryUtil), jm_getInstanceGameCanvasRunnable, [l_gameCanvas])),
        do(send(fld(this, f_gameCanvas), jm_setThread, [fld(this, f_canvasThread)])),
        do(send(fld(this, f_threadFactoryUtil), jm_start, [fld(this, f_canvasThread)])),
        if(eq(send(this, jm_getWait, []), fld(scall('JcNullWaitGameRunnable', jm_getInstance, []), f_WAIT)), [
            do(send(this, jm_setWait, [send(this, jm_getTempWait, [])]))], [])]).

    
jmethod('JcDemoCanvas', i, jm_preDemoProcess, [],
    [nop,
        if(or(not(send(fld(this, f_gameCanvas), jm_isInitialized, [])), eq(send(fld(this, f_gameCanvas), jm_getTitle, []), sf('JcNullGameCanvas', 'NO_GAME'))), [
            if(scall('JcAllBinaryMediaManager', jm_update, []), [
                if(not(send(scall('JcPrimaryPlayerQueueFactory', jm_getInstance, []), jm_process, [])), [
                    do(send(scall('JcSecondaryPlayerQueueFactory', jm_getInstance, []), jm_process, []))], [])], [])], []),
        do(send(fld(this, f_overlayPaintable), jm_update, []))]).

    
jmethod('JcDemoCanvas', i, jm_process, [],
    [nop,
        do(sup(this, 'JcRunnableCanvas', jm_process, [])),
        do(send(send(this, jm_getMenuInputProcessor, []), jm_processInputList, [])),
        do(send(this, jm_preDemoProcess, [])),
        if(eq(fld(this, f_state), 0), [
            local(l_indexedAnimationBehavior, send(send(this, jm_getSpecialAnimationInterface, []), jm_getAnimationBehavior, [])),
            if(cmp(lt, fld(l_indexedAnimationBehavior, f_loopIndex), 1), [
                do(send(fld(this, f_timeDelayHelper), jm_setStartTimeTNT, []))], []),
            local(l_demoGameMidlet, send(this, jm_getCustomCommandListener, [])),
            if(and(ne(fld(this, f_gameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])), send(fld(this, f_gameCanvas), jm_isGameOver, [])), [
                do(send(this, jm_stopGameDemo, [])),
                local(l_randomLevel, send(this, jm_getNextRandom, [])),
                local(l_gameInfo, send(send(fld(this, f_gameCanvas), jm_getLayerManager, []), jm_getGameInfo, [])),
                do(send(l_gameInfo, jm_setCurrentLevel, [l_randomLevel])),
                do(send(fld(this, f_gameCanvas), jm_setGameOver, [false])),
                do(send(this, jm_start, []))], [
                if(and(eq(fld(this, f_gameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])), send(l_demoGameMidlet, jm_isReady, [])), [
                if(not(send(fld(this, f_demoGameRunnable), jm_isRunning, [])), [
                    do(send(this, jm_startDemoGame, [])),
                    do(send(fld(this, f_demoGameRunnable), jm_setRunning, [true])),
                    local(l_thread, send(fld(this, f_threadFactoryUtil), jm_getInstanceForRunnable, [fld(this, f_demoGameRunnable)])),
                    do(send(fld(this, f_demoGameRunnable), jm_setThread, [l_thread])),
                    do(send(fld(this, f_threadFactoryUtil), jm_start, [l_thread]))], [])], [])])], [])]).

    
jmethod('JcDemoCanvas', i, jm_startDemoGame, [],
    [nop,
        do(scall('JcDemoCanvasProgressUtil', jm_showProgress, [this]))]).

    
jmethod('JcDemoCanvas', i, jm_stopGameDemo, [],
    [nop,
        if(ne(fld(this, f_gameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])), [
            do(send(fld(this, f_logUtil), jm_putF, ["Set Running False", this, "stopGameDemo"])),
            do(send(fld(this, f_gameCanvas), jm_setRunning, [false]))], []),
        do(send(scall('JcThreadUtil', jm_getInstance, []), jm_join, [fld(this, f_canvasThread)]))]).

    
jmethod('JcDemoCanvas', i, jm_showGamePaintable, [],
    [nop,
        local(l_METHOD_NAME, "showGamePaintable"),
        do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_commonStrings), f_START), this, l_METHOD_NAME])),
        local(l_isDefault, scall('JcJ2MEUtil', jm_isHTML, [])),
        if(and(and(ne(fld(this, f_gameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])), or(or(send(fld(this, f_gameCanvas), jm_isRunning, []), l_isDefault), sf('JcSWTUtil', 'isSWT'))), not(eq(send(fld(this, f_gameCanvas), jm_getType, []), sf('JcNullGameCanvas', 'TYPE')))), [
            set(fld(this, f_gameRunnable), fld(fld(this, f_gameCanvas), f_gameRunnable)),
            do(scall('JcPreLogUtil', jm_put, ["Showing Game", this, l_METHOD_NAME])),
            do(send(this, jm_setPaintableInterface, [fld(this, f_gameCanvas)]))], [
            set(fld(this, f_gameRunnable), scall('JcNullWaitGameRunnable', jm_getInstance, [])),
            do(scall('JcPreLogUtil', jm_put, ["Not Showing Game", this, l_METHOD_NAME])),
            do(send(this, jm_setPaintableInterface, [send(this, jm_getDefaultPaintableInterface, [])]))])]).

    
jmethod('JcDemoCanvas', i, jm_isReadyForStateChange, [],
    [nop,
        ret(and(not(send(fld(this, f_demoGameRunnable), jm_isRunning, [])), send(fld(this, f_gameCanvas), jm_isInitialized, [])))]).

    
jmethod('JcDemoCanvas', i, jm_processGame, [],
    [nop,
        do(send(fld(this, f_gameRunnable), jm_run, [])),
        if(and(not(send(fld(this, f_specialAnimationInterface), jm_isComplete, [])), send(this, jm_isReadyForStateChange, [])), [
            do(send(fld(this, f_specialAnimationInterface), jm_nextFrame, []))], []),
        if(and(send(fld(this, f_timeDelayHelper), jm_isTimeTNT, []), send(this, jm_isReadyForStateChange, [])), [
            do(send(this, jm_demoStateChange, []))], [
            do(send(this, jm_process, []))])]).

    
jmethod('JcDemoCanvas', i, jm_run, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
        try([
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Demo Thread"])),
            do(send(this, jm_setCurrentThread, [])),
            do(send(this, jm_setRunning, [true])),
            if(send(l_features, jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ONDEMAND)]), [
                do(send(l_progressCanvas, jm_end, []))], [
                do(send(l_progressCanvas, jm_addNormalPortion, [50, "Demo Thread Running"]))]),
            do(send(fld(this, f_fullScreenUtil), jm_initOnRun, [this, send(this, jm_getCustomCommandListener, [])])),
            do(send(this, jm_initMenu, [])),
            do(send(this, jm_initPostPaint, [])),
            do(send(this, jm_updateDemoState, [])),
            if(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD)]), [
                while(or(eq(fld(this, f_gameCanvas), scall('JcNullGameCanvas', jm_getInstance, [])), not(send(fld(this, f_gameCanvas), jm_isInitialized, []))), [
                    do(send(fld(this, f_loopTimeHelper), jm_setStartTimeTNT, [])),
                    do(send(this, jm_processGame, [])),
                    do(send(this, jm_processLoopSleep, []))]),
                local(l_demoGameRunnable, new('JcDemoGameRunnable', [this])),
                local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
                do(send(l_currentDisplayableFactory, jm_setRunnable, [l_demoGameRunnable])),
                do(send(l_currentDisplayableFactory, jm_setMyCanvas, [this])),
                do(send(scall('JcOpenGLThreadUtil', jm_getInstance, []), jm_onResume, []))], []),
            if(or(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD)]), scall('JcJ2MEUtil', jm_isHTML, [])), [
                local(l_demoGameRunnable, new('JcDemoGameRunnable', [this])),
                local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
                do(send(l_currentDisplayableFactory, jm_setRunnable, [l_demoGameRunnable])),
                do(send(l_currentDisplayableFactory, jm_setMyCanvas, [this]))], [
                while(send(this, jm_isRunning, []), [
                    do(send(this, jm_run3, []))]),
                do(send(this, jm_end, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

    
jmethod('JcDemoCanvas', i, jm_run3, [],
    [nop,
        do(send(fld(this, f_loopTimeHelper), jm_setStartTimeTNT, [])),
        do(send(this, jm_processGame, [])),
        do(send(this, jm_processLoopSleep, []))]).

    
jmethod('JcDemoCanvas', i, jm_setRunning, [l_running],
    [nop,
        do(sup(this, 'JcRunnableCanvas', jm_setRunning, [l_running])),
        try([
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
            if(l_running, [], [
                if(or(or(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL)]), scall('JcJ2MEUtil', jm_isHTML, [])), sf('JcSWTUtil', 'isSWT')), [
                    local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
                    do(send(l_currentDisplayableFactory, jm_clearRunnable, [])),
                    do(send(this, jm_end, []))], [])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_SET_RUNNING), l_e]))])], none)]).

    
jmethod('JcDemoCanvas', i, jm_end, [],
    [nop,
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        do(send(fld(this, f_baseGameStatistics), jm_add, [send(send(send(send(new('JcStringMaker', []), jm_append, [sf('JcDemoCanvas', 'BOT_GAME_STATS')]), jm_append, [send(fld(this, f_baseGameStatistics), jm_toString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]), jm_toString, [])])),
        do(send(fld(this, f_baseGameStatistics), jm_init, [])),
        if(send(l_features, jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ONDEMAND)]), [
            do(send(l_progressCanvas, jm_start, []))], []),
        do(send(fld(this, f_logUtil), jm_putF, ["Demo End", this, fld(fld(this, f_commonStrings), f_RUN)])),
        do(send(this, jm_close, [])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_removeListener, [this])),
        do(send(this, jm_stopGameDemo, []))]).

    
jmethod('JcDemoCanvas', i, jm_setGameState, [l_gameState],
    [nop]).

    
jmethod('JcDemoCanvas', i, jm_getGameState, [],
    [nop,
        ret(fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE))]).

    
jmethod('JcDemoCanvas', i, jm_getGameCanvasRunnableInterface, [],
    [nop,
        ret(fld(this, f_gameCanvas))]).

    
jmethod('JcDemoCanvas', i, jm_isDemoLoading, [],
    [nop,
        local(l_gameCanvas, fld(this, f_gameCanvas)),
        if(eq(l_gameCanvas, scall('JcNullGameCanvas', jm_getInstance, [])), [
            ret(true)], [
            if(send(l_gameCanvas, jm_isInitialized, []), [
            ret(false)], [])]),
        ret(true)]).

    
jmethod('JcDemoCanvas', i, jm_getState, [],
    [nop,
        ret(fld(this, f_state))]).

    
jmethod('JcDemoCanvas', i, jm_setState, [l_state],
    [nop,
        set(fld(this, f_state), l_state)]).

    
jmethod('JcDemoCanvas', i, jm_isHighScoreSubmitted, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Wow the AI got a high score!", this, "isHighScoreSubmitted"])),
        ret(false)]).

    
jmethod('JcDemoCanvas', i, jm_getRealHighScoresPaintable, [],
    [nop,
        ret(fld(this, f_realHighScoresPaintable))]).

    
jmethod('JcDemoCanvas', i, jm_setSpecialAnimationInterface, [l_specialAnimationInterface],
    [nop,
        do(send(l_specialAnimationInterface, jm_setFrame, [0])),
        set(fld(this, f_specialAnimationInterface), l_specialAnimationInterface)]).

    
jmethod('JcDemoCanvas', i, jm_getSpecialAnimationInterface, [],
    [nop,
        ret(fld(this, f_specialAnimationInterface))]).

    
jmethod('JcDemoCanvas', i, jm_setPaintableInterface, [l_paintableInterface],
    [nop,
        set(fld(this, f_paintableInterface), l_paintableInterface)]).

    
jmethod('JcDemoCanvas', i, jm_getPaintableInterface, [],
    [nop,
        ret(fld(this, f_paintableInterface))]).

    
jmethod('JcDemoCanvas', i, jm_setDefaultPaintableInterface, [l_defaultPaintableInterface],
    [nop,
        set(fld(this, f_defaultPaintableInterface), l_defaultPaintableInterface)]).

    
jmethod('JcDemoCanvas', i, jm_getDefaultPaintableInterface, [],
    [nop,
        ret(fld(this, f_defaultPaintableInterface))]).

    
jmethod('JcDemoCanvas', i, jm_getHighScoresFactoryInterface, [],
    [nop,
        ret(fld(this, f_highScoresFactoryInterface))]).

    
jmethod('JcDemoCanvas', i, jm_setMenuInputProcessor, [l_menuInputProcessor],
    [nop,
        set(fld(this, f_menuInputProcessor), l_menuInputProcessor)]).

    
jmethod('JcDemoCanvas', i, jm_getMenuInputProcessor, [],
    [nop,
        ret(fld(this, f_menuInputProcessor))]).

    
jmethod('JcDemoCanvas', i, jm_getMenuForm, [],
    [nop,
        ret(fld(this, f_menuForm))]).

    
jmethod('JcDemoCanvas', i, jm_setMenuForm, [l_menuForm],
    [nop,
        set(fld(this, f_menuForm), l_menuForm)]).

    
jmethod('JcDemoCanvas', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

    
jmethod('JcDemoCanvas', i, jm_getOverlayPaintable, [],
    [nop,
        ret(fld(this, f_overlayPaintable))]).

    
jmethod('JcDemoCanvas', i, jm_setBasicGameDemoPaintable, [l_basicGameDemoPaintable],
    [nop,
        set(fld(this, f_basicGameDemoPaintable), l_basicGameDemoPaintable)]).

    
jmethod('JcDemoCanvas', i, jm_getBasicGameDemoPaintable, [],
    [nop,
        ret(fld(this, f_basicGameDemoPaintable))]).

    
jmethod('JcDemoCanvas', i, jm_setTempWait, [l_tempWait],
    [nop,
        set(fld(this, f_tempWait), l_tempWait)]).

    
jmethod('JcDemoCanvas', i, jm_getTempWait, [],
    [nop,
        ret(fld(this, f_tempWait))]).

    
jmethod('JcDemoCanvas', i, jm_isSingleThread, [],
    [nop,
        ret(or(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), sf('JcSWTUtil', 'isSWT')))]).

    
jmethod('JcDemoCanvas', i, jm_isRunningInAnotherThread, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD)]), [
            ret(true)], [
            ret(send(this, jm_isRunning, []))])]).

    
jmethod('JcDemoCanvas', i, jm_getGameInitializationInterfaceFactoryInterface, [],
    [nop,
        ret(fld(this, f_gameInitializationInterfaceFactoryInterface))]).

    
jmethod('JcDemoCanvas', i, jm_getType, [],
    [nop,
        ret(sf('JcDemoCanvas', 'TYPE'))]).

    
jmethod('JcDemoCanvas', i, jm_getTitle, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_getTitle, []))]).

    
jmethod('JcDemoCanvas', i, jm_isPaused, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_isPaused, []))]).

