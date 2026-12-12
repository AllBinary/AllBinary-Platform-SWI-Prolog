% Generated Code Do Not Modify

jclass('JcStartCanvas', 'JcRunnableCanvas', ['JcGameCanvasRunnableInterface', 'JcMenuListener', 'JcDisplayChangeEventListener'], [f_basicColorFactory = null, f_features = null, f_openGLFeatureFactory = null, f_myCommandsFactory = null, f_gameAdStateFactory = null, f_gameStateFactory = null, f_gameInputStrings = null, f_formUtil = null, f_basicGameDemoPaintable = null, f_specialAnimationInterface = null, f_paintedSpecialAnimationInterface = null, f_fullScreenUtil = null, f_highScoresHelper = null, f_realHighScoresPaintable = null, f_highScoresPaintable = null, f_state = 0, f_timeDelayHelper = null, f_highScoresFactoryInterface = null, f_menuInputProcessor = null, f_menuForm = null, f_gameInitializationInterfaceFactoryInterface = null, f_initialized = false, f_defaultPaintableInterface = null, f_paintableInterface = null, f_overlayPaintable = null, f_tempWait = 0, f_inputToGameKeyMapping = null, f_gameRunnable = null, f_progressPaintable = null, f_isSingleKeyRepeatableProcessing = false, f_NONE = null, f_gameKeyEventFactory = null, f_SET_STATE = null, f_baseGameStatistics = null], ['id' = 0, 'BOT_GAME_STATS' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcStartCanvas', s, jclinit, [],
    [nop,
        do(scall('JcRunnableCanvas', jclinit, [])),
        set(sf('JcStartCanvas', 'id'), 0),
        set(sf('JcStartCanvas', 'BOT_GAME_STATS'), "Bot Game Statistics: ")]).

    
jmethod('JcStartCanvas', s, jnew, [l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue],
    [ret(alloc('JcStartCanvas', jinit_JcStartCanvas, [l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue], false))]).

jmethod('JcStartCanvas', i, jinit_JcStartCanvas, [l_abeClientInformation, l_commandListener, l_highScoresFactoryInterface, l_paintable, l_overlayPaintable, l_gameInitializationInterfaceFactoryInterface, l_isContinue],
    [nop,
        do(nv(this, 'JcRunnableCanvas', jinit_JcRunnableCanvas, [l_commandListener, fld(scall('JcCurrentDisplayableFactory', jm_getInstance, []), f_DEFAULT_CHILD_NAME_LIST), true])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, [])),
        set(fld(this, f_openGLFeatureFactory), scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_myCommandsFactory), scall('JcMyCommandsFactory', jm_getInstance, [])),
        set(fld(this, f_gameAdStateFactory), scall('JcGameAdStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_formUtil), scall('JcFormUtil', jm_getInstance, [])),
        set(fld(this, f_basicGameDemoPaintable), scall('JcStatePaintableFactory', jm_getInstance, [])),
        set(fld(this, f_specialAnimationInterface), scall('JcSpecialAnimation', jm_getInstance, [])),
        set(fld(this, f_paintedSpecialAnimationInterface), scall('JcSpecialAnimation', jm_getInstance, [])),
        set(fld(this, f_fullScreenUtil), scall('JcFullScreenUtil', jm_getInstance, [])),
        set(fld(this, f_highScoresHelper), new('JcHighScoresHelper', [])),
        set(fld(this, f_realHighScoresPaintable), new('JcHighScoresPaintable', [])),
        set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_state), 0),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [6000])),
        set(fld(this, f_menuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])),
        set(fld(this, f_menuForm), scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, [])),
        set(fld(this, f_defaultPaintableInterface), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_paintableInterface), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_tempWait), fld(scall('JcNullWaitGameRunnable', jm_getInstance, []), f_WAIT)),
        set(fld(this, f_inputToGameKeyMapping), send(send(scall('JcPlatformInputMappingFactory', jm_getInstance, []), jm_getPersistentInputMappingInstance, []), jm_getInputMapping, [])),
        set(fld(this, f_gameRunnable), scall('JcNullWaitGameRunnable', jm_getInstance, [])),
        set(fld(this, f_progressPaintable), scall('JcProgressCanvasFactory', jm_getLazyInstance, [])),
        set(fld(this, f_isSingleKeyRepeatableProcessing), send(fld(this, f_features), jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)])),
        set(fld(this, f_NONE), fld(scall('JcGameKeyFactory', jm_getInstance, []), f_NONE)),
        set(fld(this, f_gameKeyEventFactory), scall('JcGameKeyEventFactory', jm_getInstance, [])),
        set(fld(this, f_SET_STATE), "setState"),
        set(fld(this, f_baseGameStatistics), scall('JcGameStatisticsFactory', jm_getInstance, [])),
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
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcStartCanvas', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcStartCanvas', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        try([
            local(l_scrollSelectionForm, send(this, jm_getMenuForm, [])),
            if(ne(l_scrollSelectionForm, null), [
                local(l_formType, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
                local(l_rectangle, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
                do(send(l_scrollSelectionForm, jm_init, [l_rectangle, l_formType]))], []),
            do(send(fld(this, f_overlayPaintable), jm_init, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT), l_e]))])], none)]).

    
jmethod('JcStartCanvas', i, jm_getCustomCommands, [],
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

    
jmethod('JcStartCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        local(l_commandArray, send(this, jm_getCustomCommands, [])),
        local(l_size, alen(l_commandArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_addCommand, [idx(l_commandArray, l_index)]))]),
        do(scall('JcCustomGameMenuUtil', jm_add, [this])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcStartCanvas', i, jm_initPostPaint, [],
    [nop]).

    
jmethod('JcStartCanvas', i, jm_mediaInit, [],
    [nop,
        do(scall('JcAllBinaryMediaManager', jm_init, [scall('JcEarlySoundsFactory', jm_getInstance, [])]))]).

    
jmethod('JcStartCanvas', i, jm_itemStateChanged, [l_item],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcStartCanvas', i, jm_initMenu, [],
    [nop,
        do(send(this, jm_close, [])),
        do(send(this, jm_open, []))]).

    
jmethod('JcStartCanvas', i, jm_open, [],
    [nop,
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_addListenerInterface, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_addListener, [send(this, jm_getMenuInputProcessor, [])]))]).

    
jmethod('JcStartCanvas', i, jm_close, [],
    [nop,
        do(send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_removeListener, [send(this, jm_getMenuInputProcessor, [])])),
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_removeListener, [send(this, jm_getMenuInputProcessor, [])]))]).

    
jmethod('JcStartCanvas', i, jm_getSourceId, [],
    [nop,
        ret(sf('JcStartCanvas', 'id'))]).

    
jmethod('JcStartCanvas', i, jm_keyPressed, [l_keyCode],
    [nop,
        do(send(this, jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcStartCanvas', i, jm_keyReleased, [l_keyCode],
    [nop,
        do(send(this, jm_keyReleasedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcStartCanvas', i, jm_keyRepeated, [l_keyCode],
    [nop,
        do(send(this, jm_keyRepeatedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcStartCanvas', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(this, jm_addGameKeyEvent, [l_keyCode, false]))]).

    
jmethod('JcStartCanvas', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(this, jm_removeGameKeyEvent, [l_keyCode, false]))]).

    
jmethod('JcStartCanvas', i, jm_keyRepeatedByDevice, [l_keyCode, l_deviceId],
    [nop,
        if(fld(this, f_isSingleKeyRepeatableProcessing), [
            do(send(this, jm_addGameKeyEvent, [l_keyCode, true]))], [])]).

    
jmethod('JcStartCanvas', i, jm_addGameKeyEvent, [l_keyCode, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            if(ne(l_gameKey, fld(this, f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey])),
                do(send(scall('JcDownGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_ADD_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcStartCanvas', i, jm_removeGameKeyEvent, [l_keyCode, l_repeated],
    [nop,
        try([
            local(l_gameKey, send(fld(this, f_inputToGameKeyMapping), jm_getInstanceForCanvas, [this, l_keyCode])),
            if(ne(l_gameKey, fld(this, f_NONE)), [
                local(l_gameKeyEvent, send(fld(this, f_gameKeyEventFactory), jm_getInstanceForInput, [this, l_gameKey])),
                do(send(scall('JcUpGameKeyEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameKeyEvent]))], [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_NO_KEY)]), jm_appendint, [l_keyCode]), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT)]))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, ["Key Event Error", this, fld(fld(this, f_gameInputStrings), f_REMOVE_KEY_EVENT), l_e]))])], none)]).

    
jmethod('JcStartCanvas', i, jm_pause, [],
    [nop,
        do(send(this, jm_close, [])),
        do(send(this, jm_setPaused, [true]))]).

    
jmethod('JcStartCanvas', i, jm_unPause, [],
    [nop,
        do(send(this, jm_open, [])),
        do(send(this, jm_setPaused, [false]))]).

    
jmethod('JcStartCanvas', i, jm_isPausable, [],
    [nop,
        if(eq(send(scall('JcCurrentDisplayableFactory', jm_getInstance, []), jm_getUsedRunnable, []), scall('JcNullWaitGameRunnable', jm_getInstance, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcStartCanvas', i, jm_isGameOver, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]), jm_append, [" since not a game"]), jm_toString, []), this, "isGameOver"])),
        ret(false)]).

    
jmethod('JcStartCanvas', i, jm_setLoadStateHashtable, [l_hashtable],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Trying to continue a demo lol - only continue a game canvas not the demo", this, "setLoadStateHashtable"]))]).

    
jmethod('JcStartCanvas', i, jm_getLoadStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Trying to continue a demo lol - only continue a game canvas not the demo", this, "getLoadStateHashtable"])),
        ret(fld(fld(this, f_stdUtil), f_NULL_TABLE))]).

    
jmethod('JcStartCanvas', i, jm_getCurrentStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Trying to save the AI lol", this, "getCurrentStateHashtable"])),
        ret(fld(fld(this, f_stdUtil), f_NULL_TABLE))]).

    
jmethod('JcStartCanvas', i, jm_setHighScoreSubmitted, [l_isNotUsed],
    [nop]).

    
jmethod('JcStartCanvas', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_paintableInterface), jm_paint, [l_graphics])),
        do(send(fld(this, f_paintedSpecialAnimationInterface), jm_paintXY, [l_graphics, 0, 0])),
        do(send(fld(this, f_highScoresPaintable), jm_paint, [l_graphics])),
        do(send(send(this, jm_getBasicGameDemoPaintable, []), jm_paint, [l_graphics])),
        do(send(fld(this, f_overlayPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_progressPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcStartCanvas', i, jm_paintThreed, [l_graphics],
    [nop,
        do(send(fld(this, f_paintableInterface), jm_paintThreed, [l_graphics])),
        do(send(fld(this, f_paintedSpecialAnimationInterface), jm_paintThreedXYZ, [l_graphics, 0, 0, 0]))]).

    
jmethod('JcStartCanvas', i, jm_processGameOver, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Not Implemented since not a game", this, "setGameOver"]))]).

    
jmethod('JcStartCanvas', i, jm_demoStateChange, [],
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

    
jmethod('JcStartCanvas', i, jm_updateDemoState, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_createInstance, [fld(this, f_state)]), jm_toString, []), this, fld(this, f_SET_STATE)])),
        do(send(send(this, jm_getBasicGameDemoPaintable, []), jm_setState, [fld(this, f_state)])),
        if(eq(fld(this, f_state), 0), [
            set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
            set(fld(this, f_paintedSpecialAnimationInterface), send(this, jm_getSpecialAnimationInterface, [])),
            do(send(send(this, jm_getSpecialAnimationInterface, []), jm_reset, []))], [
            if(eq(fld(this, f_state), 1), [
            set(fld(this, f_paintedSpecialAnimationInterface), scall('JcSpecialAnimation', jm_getInstance, []))], [
            if(eq(fld(this, f_state), 2), [
            set(fld(this, f_highScoresPaintable), send(this, jm_getRealHighScoresPaintable, []))], [])])]),
        local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
        do(send(l_gameAdState, jm_processPageAdState, []))]).

    
jmethod('JcStartCanvas', i, jm_getNextRandom, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcStartCanvas', i, jm_createGameLayerManager, [l_randomValue],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcStartCanvas', i, jm_createRunnable, [l_randomLevel],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcStartCanvas', i, jm_createCanvas, [],
    [nop,
        set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        local(l_randomLevel, send(this, jm_getNextRandom, []))]).

    
jmethod('JcStartCanvas', i, jm_start, [],
    [nop]).

    
jmethod('JcStartCanvas', i, jm_preDemoProcess, [],
    [nop,
        do(send(fld(this, f_overlayPaintable), jm_update, []))]).

    
jmethod('JcStartCanvas', i, jm_process, [],
    [nop,
        do(send(send(this, jm_getMenuInputProcessor, []), jm_processInputList, [])),
        do(send(this, jm_preDemoProcess, [])),
        if(eq(fld(this, f_state), 0), [
            local(l_indexedAnimationBehavior, send(send(this, jm_getSpecialAnimationInterface, []), jm_getAnimationBehavior, [])),
            if(cmp(lt, fld(l_indexedAnimationBehavior, f_loopIndex), 1), [
                do(send(fld(this, f_timeDelayHelper), jm_setStartTimeTNT, []))], []),
            local(l_demoGameMidlet, send(this, jm_getCustomCommandListener, []))], [])]).

    
jmethod('JcStartCanvas', i, jm_startDemoGame, [],
    [nop]).

    
jmethod('JcStartCanvas', i, jm_processGame, [],
    [nop,
        do(send(fld(this, f_gameRunnable), jm_run, [])),
        do(send(fld(this, f_specialAnimationInterface), jm_nextFrame, [])),
        do(send(this, jm_process, []))]).

    
jmethod('JcStartCanvas', i, jm_run, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
        try([
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Demo Thread"])),
            do(send(this, jm_setCurrentThread, [])),
            do(send(this, jm_setRunning, [true])),
            if(send(fld(this, f_features), jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ONDEMAND)]), [
                do(send(l_progressCanvas, jm_end, []))], [
                do(send(l_progressCanvas, jm_addNormalPortion, [50, "Demo Thread Running"]))]),
            do(send(fld(this, f_fullScreenUtil), jm_initOnRun, [this, send(this, jm_getCustomCommandListener, [])])),
            do(send(this, jm_initMenu, [])),
            do(send(this, jm_initPostPaint, [])),
            do(send(this, jm_updateDemoState, [])),
            if(send(fld(this, f_features), jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AS_GAME_THREAD)]), [
                do(send(scall('JcOpenGLThreadUtil', jm_getInstance, []), jm_onResume, []))], []),
            if(or(send(fld(this, f_features), jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AS_GAME_THREAD)]), scall('JcJ2MEUtil', jm_isHTML, [])), [], [
                while(send(this, jm_isRunning, []), [
                    do(send(fld(this, f_loopTimeHelper), jm_setStartTimeTNT, [])),
                    do(send(this, jm_processGame, [])),
                    do(send(this, jm_processLoopSleep, []))]),
                do(send(this, jm_end, []))])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))]).

    
jmethod('JcStartCanvas', i, jm_setRunning, [l_running],
    [nop,
        do(sup(this, 'JcRunnableCanvas', jm_setRunning, [l_running])),
        try([
            if(and(or(send(fld(this, f_features), jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), scall('JcJ2MEUtil', jm_isHTML, [])), not(l_running)), [
                local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
                do(send(l_currentDisplayableFactory, jm_clearRunnable, [])),
                do(send(this, jm_end, []))], [])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_SET_RUNNING), l_e]))])], none)]).

    
jmethod('JcStartCanvas', i, jm_end, [],
    [nop,
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(fld(this, f_baseGameStatistics), jm_add, [send(send(send(send(new('JcStringMaker', []), jm_append, [sf('JcStartCanvas', 'BOT_GAME_STATS')]), jm_append, [send(fld(this, f_baseGameStatistics), jm_toString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]), jm_toString, [])])),
        do(send(fld(this, f_baseGameStatistics), jm_init, [])),
        if(send(fld(this, f_features), jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ONDEMAND)]), [
            do(send(l_progressCanvas, jm_start, []))], []),
        do(send(fld(this, f_logUtil), jm_putF, ["Demo End", this, fld(fld(this, f_commonStrings), f_RUN)])),
        do(send(this, jm_close, [])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_removeListener, [this]))]).

    
jmethod('JcStartCanvas', i, jm_setGameState, [l_gameState],
    [nop]).

    
jmethod('JcStartCanvas', i, jm_getGameState, [],
    [nop,
        ret(fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE))]).

    
jmethod('JcStartCanvas', i, jm_getState, [],
    [nop,
        ret(fld(this, f_state))]).

    
jmethod('JcStartCanvas', i, jm_setState, [l_state],
    [nop,
        set(fld(this, f_state), l_state)]).

    
jmethod('JcStartCanvas', i, jm_isHighScoreSubmitted, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Wow the AI got a high score!", this, "isHighScoreSubmitted"])),
        ret(false)]).

    
jmethod('JcStartCanvas', i, jm_getRealHighScoresPaintable, [],
    [nop,
        ret(fld(this, f_realHighScoresPaintable))]).

    
jmethod('JcStartCanvas', i, jm_setSpecialAnimationInterface, [l_specialAnimationInterface],
    [nop,
        do(send(l_specialAnimationInterface, jm_setFrame, [0])),
        set(fld(this, f_specialAnimationInterface), l_specialAnimationInterface)]).

    
jmethod('JcStartCanvas', i, jm_getSpecialAnimationInterface, [],
    [nop,
        ret(fld(this, f_specialAnimationInterface))]).

    
jmethod('JcStartCanvas', i, jm_setPaintableInterface, [l_paintableInterface],
    [nop,
        set(fld(this, f_paintableInterface), l_paintableInterface)]).

    
jmethod('JcStartCanvas', i, jm_getPaintableInterface, [],
    [nop,
        ret(fld(this, f_paintableInterface))]).

    
jmethod('JcStartCanvas', i, jm_setDefaultPaintableInterface, [l_defaultPaintableInterface],
    [nop,
        set(fld(this, f_defaultPaintableInterface), l_defaultPaintableInterface)]).

    
jmethod('JcStartCanvas', i, jm_getDefaultPaintableInterface, [],
    [nop,
        ret(fld(this, f_defaultPaintableInterface))]).

    
jmethod('JcStartCanvas', i, jm_getHighScoresFactoryInterface, [],
    [nop,
        ret(fld(this, f_highScoresFactoryInterface))]).

    
jmethod('JcStartCanvas', i, jm_setMenuInputProcessor, [l_menuInputProcessor],
    [nop,
        set(fld(this, f_menuInputProcessor), l_menuInputProcessor)]).

    
jmethod('JcStartCanvas', i, jm_getMenuInputProcessor, [],
    [nop,
        ret(fld(this, f_menuInputProcessor))]).

    
jmethod('JcStartCanvas', i, jm_getMenuForm, [],
    [nop,
        ret(fld(this, f_menuForm))]).

    
jmethod('JcStartCanvas', i, jm_setMenuForm, [l_menuForm],
    [nop,
        set(fld(this, f_menuForm), l_menuForm)]).

    
jmethod('JcStartCanvas', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

    
jmethod('JcStartCanvas', i, jm_getOverlayPaintable, [],
    [nop,
        ret(fld(this, f_overlayPaintable))]).

    
jmethod('JcStartCanvas', i, jm_setBasicGameDemoPaintable, [l_basicGameDemoPaintable],
    [nop,
        set(fld(this, f_basicGameDemoPaintable), l_basicGameDemoPaintable)]).

    
jmethod('JcStartCanvas', i, jm_getBasicGameDemoPaintable, [],
    [nop,
        ret(fld(this, f_basicGameDemoPaintable))]).

    
jmethod('JcStartCanvas', i, jm_setTempWait, [l_tempWait],
    [nop,
        set(fld(this, f_tempWait), l_tempWait)]).

    
jmethod('JcStartCanvas', i, jm_getTempWait, [],
    [nop,
        ret(fld(this, f_tempWait))]).

    
jmethod('JcStartCanvas', i, jm_isSingleThread, [],
    [nop,
        ret(or(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), sf('JcSWTUtil', 'isSWT')))]).

    
jmethod('JcStartCanvas', i, jm_isRunningInAnotherThread, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD)]), [
            ret(true)], [
            ret(send(this, jm_isRunning, []))])]).

    
jmethod('JcStartCanvas', i, jm_getGameInitializationInterfaceFactoryInterface, [],
    [nop,
        ret(fld(this, f_gameInitializationInterfaceFactoryInterface))]).

    
jmethod('JcStartCanvas', i, jm_getTitle, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_getTitle, []))]).

    
jmethod('JcStartCanvas', i, jm_isPaused, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_isPaused, []))]).

    
jmethod('JcStartCanvas', i, jm_getType, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_getType, []))]).

