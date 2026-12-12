% Generated Code Do Not Modify

jclass('JcAllBinaryGameCanvas', 'JcRunnableCanvas', ['JcAllBinaryGameCanvasInterface', 'JcGameCanvasRunnableInterface', 'JcMenuListener', 'JcIntermissionCompositeInterface', 'JcIntermissionEnableListenerInterface', 'JcPopupMenuInterface', 'JcDisplayChangeEventListener', 'JcUpdateMyFontInterface'], [f_basicColorFactory = null, f_basicSetColorUtil = null, f_touchFeatureFactory = null, f_openGLFeatureFactory = null, f_touchButtonFactory = null, f_gameAdStateFactory = null, f_gameStrings = null, f_gameInputStrings = null, f_gameStateFactory = null, f_gameTickTimeDelayHelper = null, f_gameTickDisplayInfoSingleton = null, f_gameRunnable = null, f_gamePauseRunnable = null, f_formUtil = null, f_myFormUtil = null, f_updateMyFontProcessor = null, f_myFontProcessor = null, f_gameSpecificPaintable = null, f_sensorGameUpdateProcessor = null, f_endGameInfo = null, f_startIntermissionInterface = null, f_endLevelIntermissionInterface = null, f_gameLayerManager = null, f_gameState = null, f_gameOver = false, f_initialized = false, f_gameStateTimeHelper = null, f_highScoresHelper = null, f_highScoreSubmitted = false, f_realHighScoresPaintable = null, f_highScoresPaintable = null, f_localPlayerGameInputList = null, f_isCheating = false, f_hashtable = null, f_isSingleKeyRepeatableProcessing = false, f_gameInitializationInterfaceFactoryInterface = null, f_touchButtonsPaintable = null, f_touchPaintable = null, f_cheatProcessor = null, f_gameInputProcessor = null, f_endGameProcessor = null, f_realEndGameProcessor = null, f_startIntermissionProcessor = null, f_realStartIntermissionProcessor = null, f_endGamePaintable = null, f_endGameStatePaintable = null, f_nonBotPaintable = null, f_intermissionPaintable = null, f_startIntermissionPaintable = null, f_mainStateProcessor = null, f_processGameProcessor = null, f_highScoresFactoryInterface = null, f_startLevel = 0, f_mainMenuInputProcessor = null, f_popupMenuInputProcessor = null, f_menuInputProcessor = null, f_menuForm = null, f_formPaintable = null, f_openMenuPaintable = null, f_menuPaintable = null, f_currentTouchInputFactory = null, f_colorFillPaintable = null, f_baseGameStatistics = null, f_primaryPlayerQueue = null, f_secondaryPlayerQueue = null, f_BUILD_GAME = null, f_gameTypeFactory = null, f_screenCapture = null, f_basicMotionGesturesHandler = null, f_gameKeyEventHandler = null, f_gameBehavior = null, f_menuBehavior = null, f_progressPaintable = null, f_fontHeightP = 0, f_gameCanvasStartListener = null, f_rawGameInputProcessor = null, f_rawInputProcessor = null, f_inputProcessor = null, f_YIELD_SLEEP = 0], ['id' = 0, 'TYPE' = 0], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcAllBinaryGameCanvas', s, jclinit, [],
    [nop,
        do(scall('JcRunnableCanvas', jclinit, [])),
        set(sf('JcAllBinaryGameCanvas', 'id'), 0),
        set(sf('JcAllBinaryGameCanvas', 'TYPE'), 2)]).

    
jmethod('JcAllBinaryGameCanvas', s, jnew, [l_commandListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered],
    [ret(alloc('JcAllBinaryGameCanvas', jinit_JcAllBinaryGameCanvas, [l_commandListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered], false))]).

jmethod('JcAllBinaryGameCanvas', i, jinit_JcAllBinaryGameCanvas, [l_commandListener, l_gameLayerManager, l_highScoresFactoryInterface, l_gameInitializationInterfaceFactoryInterface, l_buffered],
    [nop,
        do(nv(this, 'JcRunnableCanvas', jinit_JcRunnableCanvas, [l_commandListener, fld(scall('JcCanvasStrings', jm_getInstance, []), f_EMPTY_CHILD_NAME_LIST), true])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_basicSetColorUtil), scall('JcBasicColorSetUtil', jm_getInstance, [])),
        set(fld(this, f_touchFeatureFactory), scall('JcTouchFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_openGLFeatureFactory), scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        set(fld(this, f_touchButtonFactory), scall('JcTouchButtonFactory', jm_getInstance, [])),
        set(fld(this, f_gameAdStateFactory), scall('JcGameAdStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameStrings), scall('JcGameStrings', jm_getInstance, [])),
        set(fld(this, f_gameInputStrings), scall('JcGameInputStrings', jm_getInstance, [])),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameTickTimeDelayHelper), scall('JcGameTickTimeDelayHelperFactory', jm_getInstance, [])),
        set(fld(this, f_gameTickDisplayInfoSingleton), scall('JcGameTickDisplayInfoSingleton', jm_getInstance, [])),
        set(fld(this, f_gameRunnable), new('JcGameCanvasRunnable', [this])),
        set(fld(this, f_gamePauseRunnable), new('JcGameCanvasPauseRunnable', [this])),
        set(fld(this, f_formUtil), scall('JcFormUtil', jm_getInstance, [])),
        set(fld(this, f_myFormUtil), scall('JcMyFormUtil', jm_getInstance, [])),
        set(fld(this, f_updateMyFontProcessor), new('JcUpdateMyFontProcessor', [this])),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
        set(fld(this, f_gameSpecificPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_sensorGameUpdateProcessor), new('JcSingleSensorGameUpdateProcessor', [])),
        set(fld(this, f_endGameInfo), new('JcEndGameInfo', [])),
        set(fld(this, f_startIntermissionInterface), new('JcIntermission', [])),
        set(fld(this, f_endLevelIntermissionInterface), new('JcIntermission', [])),
        set(fld(this, f_gameLayerManager), scall('JcAllBinaryGameLayerManager', jm_getNullInstance, [])),
        set(fld(this, f_gameState), fld(fld(this, f_gameStateFactory), f_NO_GAME_STATE)),
        set(fld(this, f_gameStateTimeHelper), new('JcTimeDelayHelper', [0])),
        set(fld(this, f_realHighScoresPaintable), new('JcHighScoresPaintable', [])),
        set(fld(this, f_highScoresPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_localPlayerGameInputList), new('JcBasicArrayListD', [])),
        set(fld(this, f_hashtable), fld(fld(this, f_stdUtil), f_NULL_TABLE)),
        set(fld(this, f_gameInitializationInterfaceFactoryInterface), sf('JcBasicBuildGameInitializerFactory', 'NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY')),
        set(fld(this, f_touchButtonsPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_touchPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_cheatProcessor), scall('JcNoPlayerGameInput', jm_getInstance, [])),
        set(fld(this, f_gameInputProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_endGameProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_realEndGameProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_startIntermissionProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_realStartIntermissionProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_endGamePaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_endGameStatePaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_nonBotPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_intermissionPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_startIntermissionPaintable), scall('JcNullInitUpdatePaintable', jm_getInstance, [])),
        set(fld(this, f_mainStateProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_processGameProcessor), scall('JcProcessor', jm_getInstance, [])),
        set(fld(this, f_mainMenuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])),
        set(fld(this, f_popupMenuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])),
        set(fld(this, f_menuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])),
        set(fld(this, f_menuForm), scall('JcScrollSelectionForm', jm_getNullScrollSelectionForm, [])),
        set(fld(this, f_formPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_openMenuPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_menuPaintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_currentTouchInputFactory), scall('JcNoButtonsTouchInputFactory', jm_getInstance, [])),
        set(fld(this, f_colorFillPaintable), send(scall('JcColorFillPaintableFactory', jm_getInstance, []), jm_getInstance, [fld(fld(this, f_basicColorFactory), f_BLACK), true])),
        set(fld(this, f_baseGameStatistics), scall('JcGameStatisticsFactory', jm_getInstance, [])),
        set(fld(this, f_primaryPlayerQueue), scall('JcPrimaryPlayerQueueFactory', jm_getInstance, [])),
        set(fld(this, f_secondaryPlayerQueue), scall('JcSecondaryPlayerQueueFactory', jm_getInstance, [])),
        set(fld(this, f_BUILD_GAME), "buildGame"),
        set(fld(this, f_gameTypeFactory), scall('JcGameTypeFactory', jm_getInstance, [])),
        set(fld(this, f_screenCapture), scall('JcScreenCaptureFactory', jm_getInstance, [])),
        set(fld(this, f_basicMotionGesturesHandler), scall('JcBasicMotionGesturesHandler', jm_getInstance, [])),
        set(fld(this, f_gameKeyEventHandler), scall('JcGameKeyEventHandler', jm_getInstance, [])),
        set(fld(this, f_progressPaintable), scall('JcProgressCanvasFactory', jm_getLazyInstance, [])),
        set(fld(this, f_gameCanvasStartListener), sf('JcNullDemoPaintable', 'NULL_DEMO_PAINTABLE')),
        set(fld(this, f_rawGameInputProcessor), new('JcGameCanvasInputProcessor', [this])),
        set(fld(this, f_rawInputProcessor), new('JcFormInputProcessor', [this])),
        set(fld(this, f_inputProcessor), send(this, jm_getRawGameInputProcessor, [])),
        set(fld(this, f_YIELD_SLEEP), 100),
        set(fld(this, f_highScoresHelper), send(l_highScoresFactoryInterface, jm_createHighScoresHelper, [])),
        set(fld(this, f_gameInitializationInterfaceFactoryInterface), l_gameInitializationInterfaceFactoryInterface),
        do(send(this, jm_init, [l_gameLayerManager, l_buffered])),
        set(fld(this, f_highScoresFactoryInterface), l_highScoresFactoryInterface),
        if(or(eq(send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getGameType, []), fld(fld(this, f_gameTypeFactory), f_BOT)), eq(send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getGameType, []), fld(fld(this, f_gameTypeFactory), f_NONE))), [
            set(fld(this, f_gameBehavior), scall('JcDemoGameBehavior', jm_getInstance, [])),
            set(fld(this, f_menuBehavior), scall('JcBaseMenuBehavior', jm_getInstance, []))], [
            set(fld(this, f_gameBehavior), scall('JcBaseGameBehavior', jm_getInstance, [])),
            set(fld(this, f_menuBehavior), send(this, jm_getInGameMenuBehavior, []))]),
        do(send(this, jm_initPopupMenu, [])),
        do(send(this, jm_initMenu, [])),
        do(send(this, jm_initSpecialPaint, [])),
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_addListenerInterface, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateMeasurement, [l_graphics],
    [nop,
        try([
            local(l_font, send(l_graphics, jm_getFont, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_append, [fld(fld(this, f_canvasStrings), f_FD_WIDTH)]), jm_appendint, [scall('JcMyFontProcessor', jm_defaultCharWidth, [l_font])]), jm_append, [fld(fld(this, f_canvasStrings), f_FD_HEIGHT)]), jm_appendint, [send(l_font, jm_getHeight, [])]), jm_toString, []), this, fld(fld(this, f_canvasStrings), f_UPDATE_MEASUREMENT)])),
            set(fld(this, f_fontHeightP), send(l_font, jm_getHeight, [])),
            do(send(fld(this, f_myFormUtil), jm_updateMeasurement, [l_graphics])),
            local(l_popupMenuRectangle, send(fld(this, f_myFormUtil), jm_getPopupMenuRectangle, [])),
            local(l_basicPopupMenuPaintable, send(this, jm_getOpenMenuPaintable, [])),
            do(send(l_basicPopupMenuPaintable, jm_init, [l_popupMenuRectangle])),
            if(ne(send(this, jm_getPopupMenuInputProcessor, []), scall('JcNoMenuInputProcessor', jm_getInstance, [])), [
                local(l_popupMenuInputProcessor, send(this, jm_getPopupMenuInputProcessor, [])),
                do(send(l_popupMenuInputProcessor, jm_init, [l_popupMenuRectangle]))], []),
            set(fld(this, f_myFontProcessor), scall('JcMyFontProcessor', jm_getInstance, []))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT), l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getInGameMenuBehavior, [],
    [nop,
        ret(scall('JcInGameMenuBehavior', jm_getInstance, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setCurrentThread, [],
    [nop,
        if(scall('JcJ2MEUtil', jm_isHTML, []), [
            do(sup(this, 'JcRunnableCanvas', jm_setCurrentThreadFake, []))], [
            do(sup(this, 'JcRunnableCanvas', jm_setCurrentThread, []))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_onDisplayChangeEvent, [l_displayChangeEvent],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_append, [send(scall('JcDisplayInfoSingleton', jm_getInstance, []), jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_canvasStrings), f_UPDATE_MEASUREMENT)])),
            set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor)),
            do(send(fld(this, f_menuBehavior), jm_onDisplayChangeEvent, [this, l_displayChangeEvent]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_canvasStrings), f_ON_DISPLAY_CHANGE_EVENT), l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateMenuFromEvent, [l_displayChangeEvent],
    [nop,
        local(l_formType, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
        local(l_rectangle, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
        do(send(fld(this, f_menuForm), jm_init, [l_rectangle, l_formType])),
        if(ne(fld(this, f_currentTouchInputFactory), scall('JcNoButtonsTouchInputFactory', jm_getInstance, [])), [
            do(send(fld(this, f_touchButtonFactory), jm_toggle, [send(this, jm_isPaused, []), send(fld(this, f_currentTouchInputFactory), jm_getList, [])]))], []),
        set(fld(this, f_myFontProcessor), fld(this, f_updateMyFontProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_processSleep, [],
    [nop,
        do(sup(this, 'JcRunnableCanvas', jm_processSleep, [])),
        if(scall('JcAllBinaryMediaManager', jm_update, []), [
            if(not(send(fld(this, f_primaryPlayerQueue), jm_process, [])), [
                do(send(fld(this, f_secondaryPlayerQueue), jm_process, []))], [])], []),
        if(ne(send(fld(this, f_menuInputProcessor), jm_processInputList, []), neg(i, 1)), [
            do(send(fld(this, f_runnableCanvasRefreshHelper), jm_process, []))], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initPopupMenu, [],
    [nop,
        if(eq(fld(this, f_popupMenuInputProcessor), scall('JcNoMenuInputProcessor', jm_getInstance, [])), [
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            local(l_popupMenuRectangle, send(fld(this, f_myFormUtil), jm_getPopupMenuRectangle, [])),
            if(send(l_features, jm_isFeature, [fld(fld(this, f_touchFeatureFactory), f_TOUCH_ENABLED)]), [
                do(send(this, jm_setOpenMenuPaintable, [new('JcBasicPopupMenuPaintable', [l_popupMenuRectangle, send(fld(this, f_gameLayerManager), jm_getBackgroundBasicColor, []), send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])])),
                do(send(this, jm_setPopupMenuInputProcessor, [new('JcPopupMenuInputProcessor', [new('JcBasicArrayListD', []), neg(i, 1), this, l_popupMenuRectangle])]))], [])], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initMenu, [],
    [nop,
        try([
            do(send(fld(this, f_menuBehavior), jm_initMenu, [this]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "initMenu", l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initMenu2, [],
    [nop,
        do(send(this, jm_closeMenu, [])),
        local(l_formType, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
        local(l_gameLimitedCommandTextItemArrayFactory, scall('JcGameLimitedCommandTextItemArrayFactory', jm_getInstance, [])),
        local(l_commandTextItemArrayFactory, send(l_gameLimitedCommandTextItemArrayFactory, jm_getCommandTextItemArrayFactory, [])),
        local(l_items, send(l_commandTextItemArrayFactory, jm_getInstance, [send(this, jm_getCommandStack, []), send(fld(this, f_gameLayerManager), jm_getBackgroundBasicColor, []), send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])),
        local(l_rectangle, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
        do(send(this, jm_setMenuForm, [scall('JcCommandCurrentSelectionFormFactory', jm_getInstance, [fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), l_items, l_rectangle, l_formType, 25, false, send(fld(this, f_gameLayerManager), jm_getBackgroundBasicColor, []), send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])])),
        local(l_scrollSelectionForm, send(this, jm_getMenuForm, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(fld(this, f_touchFeatureFactory), f_TOUCH_ENABLED)]), [
            set(fld(this, f_mainMenuInputProcessor), new('JcPopupCommandFormInputProcessor', [new('JcBasicArrayListD', []), neg(i, 1), this, l_scrollSelectionForm, send(this, jm_getPopupMenuInputProcessor, [])]))], []),
        do(send(this, jm_setMenuInputProcessor, [send(this, jm_getPopupMenuInputProcessor, [])])),
        if(ne(l_scrollSelectionForm, scall('JcScrollSelectionFormNoneFactory', jm_getInstance, [])), [
            do(send(this, jm_setFormPaintable, [new('JcFormPaintable', [l_scrollSelectionForm])]))], []),
        do(send(this, jm_closeMenu, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateMenu, [],
    [nop,
        try([
            do(send(fld(this, f_menuBehavior), jm_updateMenu, [this]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "initMenu", l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateMenu2, [],
    [nop,
        local(l_scrollSelectionForm, send(this, jm_getMenuForm, [])),
        do(send(l_scrollSelectionForm, jm_deleteAll, [])),
        local(l_gameLimitedCommandTextItemArrayFactory, scall('JcGameLimitedCommandTextItemArrayFactory', jm_getInstance, [])),
        local(l_commandTextItemArrayFactory, send(l_gameLimitedCommandTextItemArrayFactory, jm_getCommandTextItemArrayFactory, [])),
        local(l_items, send(l_commandTextItemArrayFactory, jm_getInstance, [send(this, jm_getCommandStack, []), send(fld(this, f_gameLayerManager), jm_getBackgroundBasicColor, []), send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])),
        local(l_size, alen(l_items)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(l_scrollSelectionForm, jm_append, [idx(l_items, l_index)]))]),
        local(l_formType, send(scall('JcFormTypeFactory', jm_getInstance, []), jm_getFormType, [])),
        local(l_rectangle, send(fld(this, f_formUtil), jm_createFormRectangle, [])),
        do(send(l_scrollSelectionForm, jm_init, [l_rectangle, l_formType]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_pause, [],
    [nop,
        do(send(fld(this, f_gameBehavior), jm_pause, [this])),
        do(send(this, jm_closeMenu, [])),
        do(sup(this, 'JcRunnableCanvas', jm_pause, [])),
        do(send(fld(this, f_touchButtonFactory), jm_toggle, [send(this, jm_isPaused, []), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])])),
        do(send(fld(this, f_tsUtil), jm_gc, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_unPause, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_gameStrings), f_UNPAUSE)])),
        do(send(this, jm_closeMenu, [])),
        do(send(fld(this, f_tsUtil), jm_gc, [])),
        do(sup(this, 'JcRunnableCanvas', jm_unPause, [])),
        do(send(fld(this, f_touchButtonFactory), jm_toggle, [send(this, jm_isPaused, []), send(scall('JcBasicArrayListUtil', jm_getInstance, []), jm_getImmutableInstance, [])])),
        do(send(fld(this, f_gameBehavior), jm_unPause, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isPausable, [],
    [nop,
        if(eq(send(scall('JcCurrentDisplayableFactory', jm_getInstance, []), jm_getUsedRunnable, []), scall('JcNullWaitGameRunnable', jm_getInstance, [])), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_popupMenu, [],
    [nop,
        do(send(fld(this, f_menuBehavior), jm_popupMenu, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_popupMenu2, [],
    [nop,
        do(send(fld(this, f_primaryPlayerQueue), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
        do(send(this, jm_setMenuPaintable, [send(this, jm_getFormPaintable, [])])),
        do(send(this, jm_setMenuInputProcessor, [fld(this, f_mainMenuInputProcessor)])),
        do(send(fld(this, f_basicMotionGesturesHandler), jm_addListenerInterface, [fld(this, f_mainMenuInputProcessor)])),
        do(send(fld(this, f_gameKeyEventHandler), jm_addListener, [fld(this, f_mainMenuInputProcessor)]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_toggleMenu, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_gameStrings), f_TOGGLE_MENU)])),
        if(eq(send(this, jm_getMenuPaintable, []), send(this, jm_getOpenMenuPaintable, [])), [
            do(send(this, jm_pause, [])),
            do(send(this, jm_updateMenu, [])),
            do(send(this, jm_popupMenu, []))], [
            if(eq(send(this, jm_getMenuPaintable, []), send(this, jm_getFormPaintable, [])), [
            do(send(fld(this, f_primaryPlayerQueue), jm_add, [scall('JcSelectSound', jm_getInstance, [])])),
            do(send(this, jm_unPause, []))], [])])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_closeMenu, [],
    [nop,
        do(send(fld(this, f_menuBehavior), jm_closeMenu, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_closeMenu2, [],
    [nop,
        do(send(this, jm_setMenuPaintable, [send(this, jm_getOpenMenuPaintable, [])])),
        do(send(fld(this, f_basicMotionGesturesHandler), jm_removeListener, [fld(this, f_mainMenuInputProcessor)])),
        do(send(fld(this, f_gameKeyEventHandler), jm_removeListener, [fld(this, f_mainMenuInputProcessor)])),
        do(send(this, jm_setMenuInputProcessor, [send(this, jm_getPopupMenuInputProcessor, [])]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_open, [],
    [nop,
        do(send(fld(this, f_basicMotionGesturesHandler), jm_addListenerInterface, [fld(this, f_menuInputProcessor)])),
        do(send(fld(this, f_gameKeyEventHandler), jm_addListener, [fld(this, f_menuInputProcessor)]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_close, [],
    [nop,
        do(send(fld(this, f_basicMotionGesturesHandler), jm_removeListener, [fld(this, f_menuInputProcessor)])),
        do(send(fld(this, f_gameKeyEventHandler), jm_removeListener, [fld(this, f_menuInputProcessor)])),
        do(send(fld(this, f_primaryPlayerQueue), jm_clear, [])),
        do(send(fld(this, f_secondaryPlayerQueue), jm_clear, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_processorInit, [],
    [nop,
        do(send(this, jm_setMainStateProcessor, [scall('JcProcessor', jm_getInstance, [])])),
        do(send(this, jm_setProcessGameProcessorInit, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setProcessGameProcessorInit, [],
    [nop,
        do(send(this, jm_setProcessGameProcessor, [new('JcGameProcessor', [this])]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initSpecialPaint, [],
    [nop,
        do(send(fld(this, f_menuBehavior), jm_initSpecialPaint, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_init, [l_gameLayerManager, l_buffered],
    [nop,
        do(send(fld(this, f_gameStateTimeHelper), jm_setStartTimeTNT, [])),
        do(send(this, jm_setHighScoreSubmitted, [false])),
        do(send(this, jm_setLayerManager, [l_gameLayerManager])),
        if(not(l_buffered), [
            local(l_BUFF_MESSAGE, "XXX Not Buffering Causes Concurrency Issues XXX"),
            do(send(fld(this, f_logUtil), jm_putF, [l_BUFF_MESSAGE, this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)]))], [
            throw(new('JcException', ["Buffering is disabled"]))]),
        do(send(this, jm_setGameInputProcessor, [scall('JcProcessor', jm_getInstance, [])])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(scall('JcGameFeatureFactory', jm_getInstance, []), f_CHEATING)]), [
            set(fld(this, f_isCheating), true),
            set(fld(this, f_cheatProcessor), new('JcCheatGameInputProcessor', [this])),
            do(send(fld(this, f_gameKeyEventHandler), jm_addListener, [fld(this, f_cheatProcessor)]))], [
            set(fld(this, f_isCheating), false),
            set(fld(this, f_cheatProcessor), scall('JcNoPlayerGameInput', jm_getInstance, []))]),
        set(fld(this, f_realEndGameProcessor), new('JcEndGameProcessor', [this])),
        do(send(this, jm_setEndGameProcessor, [scall('JcProcessor', jm_getInstance, [])])),
        set(fld(this, f_realStartIntermissionProcessor), new('JcStartIntermissionProcessor', [this])),
        set(fld(this, f_startIntermissionProcessor), scall('JcProcessor', jm_getInstance, [])),
        do(send(this, jm_setEndGameStatePaintable, [new('JcEndGamePaintable', [this])])),
        do(send(this, jm_setEndGamePaintable, [scall('JcNullPaintable', jm_getInstance, [])])),
        do(send(this, jm_setIntermissionPaintable, [scall('JcNullPaintable', jm_getInstance, [])])),
        do(send(send(this, jm_getStartIntermissionInterface, []), jm_setListener, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_notifyIntermission, [l_enable],
    [nop,
        if(l_enable, [
            set(fld(this, f_startIntermissionProcessor), fld(this, f_realStartIntermissionProcessor))], [
            set(fld(this, f_startIntermissionProcessor), scall('JcProcessor', jm_getInstance, []))]),
        if(l_enable, [
            do(send(this, jm_setIntermissionPaintable, [send(this, jm_getStartIntermissionPaintable, [])]))], [
            do(send(this, jm_setIntermissionPaintable, [scall('JcNullPaintable', jm_getInstance, [])]))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_mediaInit, [],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initConfigurable, [l_abeClientInformation],
    [nop,
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_addNormalPortion, [50, "Setting Configurables"])),
        do(send(scall('JcGameInitializationUtil', jm_getInstance, []), jm_initGame, [l_abeClientInformation, this, fld(this, f_gameInitializationInterfaceFactoryInterface)])),
        local(l_gameFeatureFactory, scall('JcGameFeatureFactory', jm_getInstance, [])),
        local(l_changedGameFeatureListener, scall('JcChangedGameFeatureListener', jm_getInstance, [])),
        if(send(l_changedGameFeatureListener, jm_isChangedFeature, [fld(l_gameFeatureFactory, f_SOUND)]), [
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Sound Changing To: "]), jm_appendboolean, [send(l_features, jm_isFeature, [fld(l_gameFeatureFactory, f_SOUND)])]), jm_toString, []), this, "initConfigurable"])),
            do(send(this, jm_mediaInit, [])),
            do(send(l_changedGameFeatureListener, jm_remove, [fld(l_gameFeatureFactory, f_SOUND)]))], []),
        local(l_sensorFeatureFactory, scall('JcSensorFeatureFactory', jm_getInstance, [])),
        if(or(or(send(l_changedGameFeatureListener, jm_isChangedFeature, [fld(l_sensorFeatureFactory, f_ORIENTATION_SENSORS)]), send(l_changedGameFeatureListener, jm_isChangedFeature, [fld(l_sensorFeatureFactory, f_NO_ORIENTATION)])), send(l_changedGameFeatureListener, jm_isChangedFeature, [fld(l_sensorFeatureFactory, f_SIMULATED_ORIENTATION_SENSORS)])), [
            do(send(l_changedGameFeatureListener, jm_remove, [fld(l_sensorFeatureFactory, f_NO_ORIENTATION)])),
            do(send(l_changedGameFeatureListener, jm_remove, [fld(l_sensorFeatureFactory, f_ORIENTATION_SENSORS)])),
            do(send(l_changedGameFeatureListener, jm_remove, [fld(l_sensorFeatureFactory, f_SIMULATED_ORIENTATION_SENSORS)]))], []),
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        do(send(this, jm_loadResourceLoadingLevel, [fld(l_resourceLoadingLevelFactory, f_LOAD_GAME)]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initApp, [l_abeClientInformation],
    [nop,
        do(send(this, jm_initConfigurable, [l_abeClientInformation])),
        do(send(this, jm_processorInit, [])),
        do(send(fld(this, f_sensorGameUpdateProcessor), jm_process, [fld(this, f_gameLayerManager)])),
        do(send(fld(this, f_sensorGameUpdateProcessor), jm_sendNotifications, [fld(this, f_gameLayerManager)])),
        do(send(this, jm_initTouch, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initTouch, [],
    [nop,
        local(l_gameInitializedEvent, fld(scall('JcGameInitializationUtil', jm_getInstance, []), f_EVENT)),
        local(l_resourceLoadingLevelFactory, scall('JcResourceLoadingLevelFactory', jm_getInstance, [])),
        do(send(l_gameInitializedEvent, jm_setResourceLoadingLevel, [fld(l_resourceLoadingLevelFactory, f_LOAD_TOUCH)])),
        do(send(scall('JcGameInitializedEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameInitializedEvent])),
        do(send(fld(this, f_touchButtonFactory), jm_defaultList, [])),
        do(send(this, jm_updateTouch, [])),
        do(send(this, jm_postInitTouch, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateCurrentTouchInputFactory, [l_nextTouchInput],
    [nop,
        if(ne(l_nextTouchInput, fld(this, f_currentTouchInputFactory)), [
            set(fld(this, f_currentTouchInputFactory), l_nextTouchInput),
            do(scall('JcPreLogUtil', jm_put, [send(fld(this, f_currentTouchInputFactory), jm_toString, []), this, fld(fld(this, f_gameInputStrings), f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY)])),
            do(send(fld(this, f_touchButtonFactory), jm_toggle, [send(this, jm_isPaused, []), send(fld(this, f_currentTouchInputFactory), jm_getList, [])]))], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateTouch, [],
    [nop,
        do(send(fld(this, f_gameBehavior), jm_updateTouch, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateTouch2, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(fld(this, f_touchFeatureFactory), f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)]), [
            if(eq(bin(i, sub, send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getCurrentLevel, []), send(this, jm_getStartLevel, [])), 1), [
                do(send(this, jm_setTouchPaintableP, [scall('JcNullPaintable', jm_getInstance, [])]))], [])], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_postInitTouch, [],
    [nop,
        do(send(this, jm_setTouchButtonsPaintable, [scall('JcTouchButtonsPaintableFactory', jm_getInstance, [send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])])),
        do(send(this, jm_updateScreenButtonPaintable, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommands, [])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_addCommands, [],
    [nop,
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        local(l_myCommandsFactory, scall('JcMyCommandsFactory', jm_getInstance, [])),
        if(ne(scall('JcDebugFactory', jm_getInstance, []), scall('JcNoDebug', jm_getInstance, [])), [
            do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_START_TRACE)]))], []),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_RESTART_COMMAND)])),
        do(send(this, jm_addCommand, [fld(l_myCommandsFactory, f_PAUSE_COMMAND)])),
        do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_QUIT_COMMAND)])),
        local(l_isOverScan, send(send(scall('JcOperatingSystemFactory', jm_getInstance, []), jm_getOperatingSystemInstance, []), jm_isOverScan, [])),
        if(scall('JcJ2MEUtil', jm_isHTML, []), [], [
            if(sf('JcSWTUtil', 'isSWT'), [], [
            if(not(l_isOverScan), [
            if(and(send(scall('JcTouchScreenFactory', jm_getInstance, []), jm_isTouch, []), send(new('JcInGameFeatures', []), jm_isAny, [])), [
                do(send(this, jm_addCommand, [sf('JcInGameOptionsForm', 'DISPLAY')]))], []),
            do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_SAVE)])),
            do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_DISPLAY_LOAD_FORM)]))], [])])])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_itemStateChanged, [l_item],
    [nop,
        try([
            local(l_itemLabel, send(l_item, jm_getLabel, [])),
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonLabels), f_ITEM_LABEL)]), jm_append, [l_itemLabel]), jm_toString, []), this, "itemStateChanged"])),
            if(inst(l_item, 'JcChoiceGroup'), [
                local(l_gameFeatureUtil, scall('JcGameFeatureUtil', jm_getInstance, [])),
                if(send(l_gameFeatureUtil, jm_isExclusive, [l_itemLabel]), [
                    do(send(l_gameFeatureUtil, jm_updateExclusiveForChoiceGroup, [l_item]))], [
                    do(send(l_gameFeatureUtil, jm_updateMultiple, [l_item]))])], []),
            do(send(fld(this, f_sensorGameUpdateProcessor), jm_process, [fld(this, f_gameLayerManager)])),
            do(send(this, jm_updateTouch, [])),
            do(send(this, jm_updateScreenButtonPaintable, [])),
            do(send(fld(this, f_sensorGameUpdateProcessor), jm_sendNotifications, [fld(this, f_gameLayerManager)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "itemStateChanged", l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateScreenButtonPaintable, [],
    [nop,
        do(send(fld(this, f_gameBehavior), jm_updateScreenButtonPaintable, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateScreenButtonPaintable2, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isFeature, [fld(fld(this, f_touchFeatureFactory), f_AUTO_HIDE_SHOW_SCREEN_BUTTONS)]), [
            do(send(this, jm_setTouchPaintableP, [send(this, jm_getTouchButtonsPaintable, [])])),
            do(send(this, jm_setStartLevel, [send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getCurrentLevel, [])]))], [
            if(send(l_features, jm_isFeature, [fld(fld(this, f_touchFeatureFactory), f_SHOW_SCREEN_BUTTONS)]), [
            do(send(this, jm_setTouchPaintableP, [send(this, jm_getTouchButtonsPaintable, [])]))], [
            if(send(l_features, jm_isFeature, [fld(fld(this, f_touchFeatureFactory), f_HIDE_SCREEN_BUTTONS)]), [
            do(send(this, jm_setTouchPaintableP, [scall('JcNullPaintable', jm_getInstance, [])]))], [
            do(send(this, jm_setTouchPaintableP, [scall('JcNullPaintable', jm_getInstance, [])]))])])])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getLayerManager, [],
    [nop,
        ret(fld(this, f_gameLayerManager))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setLayerManager, [l_layerManager],
    [nop,
        set(fld(this, f_gameLayerManager), l_layerManager)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isGameOver, [],
    [nop,
        ret(fld(this, f_gameOver))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setGameOver, [l_gameOver],
    [nop,
        set(fld(this, f_gameOver), l_gameOver)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_processGameOver, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_gameStrings), f_SET_GAME_OVER)])),
        do(send(this, jm_setGameOver, [true])),
        do(send(this, jm_removePauseCommand, [])),
        do(send(this, jm_setGameState, [fld(fld(this, f_gameStateFactory), f_SHOW_END_RESULT_GAME_STATE)])),
        do(send(this, jm_setEndGamePaintable, [send(this, jm_getEndGameStatePaintable, [])]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isHighScoreSubmitted, [],
    [nop,
        ret(fld(this, f_highScoreSubmitted))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setHighScoreSubmitted, [l_highScoreSubmitted],
    [nop,
        set(fld(this, f_highScoreSubmitted), l_highScoreSubmitted),
        if(l_highScoreSubmitted, [
            do(send(fld(this, f_highScoresHelper), jm_setSelectedHighScores, [scall('JcNullHighScoresSingletonFactory', jm_getInstance, [])]))], []),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["isHighScoreSubmitted: "]), jm_appendboolean, [l_highScoreSubmitted]), jm_toString, []), this, "setHighScoreSubmitted"]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getGameState, [],
    [nop,
        ret(fld(this, f_gameState))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setGameState, [l_gameState],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameStrings), f_GAME_STATE)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_gameState])]), jm_toString, []), this, fld(fld(this, f_gameStrings), f_SET_GAME_STATE)])),
        set(fld(this, f_gameState), l_gameState),
        do(send(fld(this, f_gameStateTimeHelper), jm_setStartTimeTNT, [])),
        do(send(this, jm_updateEndGameProcessor, [])),
        do(send(this, jm_updateGameKeyEventProcessor, [])),
        do(send(fld(this, f_gameBehavior), jm_setGameState, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateGameState, [],
    [nop,
        local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
        do(send(l_gameAdState, jm_processAdState, [fld(this, f_gameState), send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getGameType, [])])),
        if(ne(fld(this, f_gameState), fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE)), [
            do(send(l_gameAdState, jm_processPageAdState, []))], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateGameKeyEventProcessor, [],
    [nop,
        if(or(ne(send(this, jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE)), fld(this, f_isCheating)), [], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_removeAllGameKeyInputListenersOnBuild, [],
    [nop,
        do(send(this, jm_removeAllGameKeyInputListeners, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_removeAllGameKeyInputListeners, [],
    [nop,
        do(send(fld(this, f_gameBehavior), jm_removeAllGameKeyInputListeners, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_removeAllGameKeyInputListeners2, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, ["Remove PlayerInput Listeners", this, "removeAllGameKeyInputListeners"])),
        for([local(l_index, bin(i, sub, send(fld(this, f_localPlayerGameInputList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_playerGameInput, send(fld(this, f_localPlayerGameInputList), jm_get, [l_index])),
            do(send(this, jm_removeKeyInputListener, [l_playerGameInput])),
            do(send(l_playerGameInput, jm_removeNonAIInputGameKeyEvents, []))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_removeKeyInputListener, [l_playerGameInput],
    [nop,
        do(send(fld(this, f_gameKeyEventHandler), jm_removeListener, [l_playerGameInput]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateEndGameProcessor, [],
    [nop,
        do(send(fld(this, f_gameBehavior), jm_updateEndGameProcessor, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateEndGameProcessor2, [],
    [nop,
        if(or(eq(send(this, jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_SHOW_END_RESULT_GAME_STATE)), eq(send(this, jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_SHOW_HIGH_SCORE_GAME_STATE))), [
            do(send(this, jm_setEndGameProcessor, [fld(this, f_realEndGameProcessor)]))], [
            do(send(this, jm_setEndGameProcessor, [scall('JcProcessor', jm_getInstance, [])]))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_buildGameInit, [l_isPortion],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_cleanupGame, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CLEANUP)])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_addNormalPortion, [10, "Cleaning Up"])),
        do(send(fld(this, f_primaryPlayerQueue), jm_clear, [])),
        do(send(fld(this, f_secondaryPlayerQueue), jm_clear, [])),
        do(send(scall('JcGameLevelDisplayChangeEventListenersFactory', jm_getInstance, []), jm_clear, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_loadResourceLoadingLevel, [l_resourceLoadingLevel],
    [nop,
        local(l_gameInitializedEvent, fld(scall('JcGameInitializationUtil', jm_getInstance, []), f_EVENT)),
        do(send(l_gameInitializedEvent, jm_setResourceLoadingLevel, [l_resourceLoadingLevel])),
        do(send(scall('JcGameInitializedEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameInitializedEvent]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_loadResources, [l_level],
    [nop,
        local(l_gameInitializedEvent, fld(scall('JcGameInitializationUtil', jm_getInstance, []), f_EVENT)),
        do(send(l_gameInitializedEvent, jm_setLevel, [l_level])),
        do(send(scall('JcGameInitializedEventHandler', jm_getInstance, []), jm_fireEvent, [l_gameInitializedEvent]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_updateColor, [],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_buildGame, [l_portion],
    [nop,
        do(send(fld(this, f_screenCapture), jm_endRecording, [])),
        do(send(fld(this, f_screenCapture), jm_startRecording, [])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_addNormalPortion, [l_portion, "Generic Build"])),
        do(send(this, jm_removeAllGameKeyInputListenersOnBuild, [])),
        do(send(this, jm_updateTouch, [])),
        do(send(l_progressCanvas, jm_addNormalPortion, [l_portion, "High Scores"])),
        do(send(fld(this, f_highScoresFactoryInterface), jm_fetchHighScores, [send(fld(this, f_gameLayerManager), jm_getGameInfo, []), fld(this, f_highScoresHelper)])),
        do(send(this, jm_setHighScoresPaintable, [scall('JcNullPaintable', jm_getInstance, [])])),
        do(send(l_progressCanvas, jm_addNormalPortion, [l_portion, "Finishing."])),
        do(send(send(this, jm_getEndGameInfoP, []), jm_update, [send(send(this, jm_getLayerManager, []), jm_getGameInfo, []), this])),
        set(fld(this, f_isSingleKeyRepeatableProcessing), send(l_features, jm_isFeature, [fld(scall('JcInputFeatureFactory', jm_getInstance, []), f_SINGLE_KEY_REPEAT_PRESS)])),
        do(send(this, jm_setGameOver, [false])),
        do(send(l_progressCanvas, jm_addNormalPortion, [l_portion, "Finishing.."])),
        do(send(this, jm_updateColor, [])),
        do(send(send(this, jm_getStartIntermissionPaintable, []), jm_update, [])),
        if(not(send(this, jm_isRunningInAnotherThread, [])), [
            ret], []),
        do(send(l_progressCanvas, jm_addNormalPortion, [l_portion, "Finishing..."])),
        if(or(send(this, jm_isMainCanvas, []), not(send(this, jm_isInitialized, []))), [
            if(send(l_features, jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ONDEMAND)]), [
                if(ne(send(this, jm_getCustomCommandListener, []), null), [
                    do(send(l_progressCanvas, jm_end, []))], [])], [
                do(send(l_progressCanvas, jm_end, []))]),
            do(send(this, jm_setInitialized, [true]))], []),
        if(eq(send(this, jm_getCustomCommandListener, []), sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER')), [
            do(send(fld(this, f_logUtil), jm_putF, ["Show Game Paintable in DemoCanvas Thread", this, fld(this, f_BUILD_GAME)])),
            do(send(fld(this, f_gameCanvasStartListener), jm_showGamePaintable, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["No GameCanvasStartListener", this, fld(this, f_BUILD_GAME)]))]),
        do(send(fld(this, f_colorFillPaintable), jm_setBasicColorP, [send(fld(this, f_gameLayerManager), jm_getBackgroundBasicColor, [])])),
        do(send(fld(this, f_gameBehavior), jm_buildGame, [this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_buildGame2, [],
    [nop,
        do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_ENABLE_PLAYER_GAME_INPUTS)]), jm_appendint, [send(fld(this, f_localPlayerGameInputList), jm_size, [])]), jm_toString, []), this, fld(this, f_BUILD_GAME)])),
        local(l_playerGameInput, null),
        for([local(l_index, bin(i, sub, send(fld(this, f_localPlayerGameInputList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_playerGameInput, send(fld(this, f_localPlayerGameInputList), jm_get, [l_index])),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_gameInputStrings), f_ENABLE_PLAYER_GAME_INPUT)]), jm_append, [send(l_playerGameInput, jm_toString, [])]), jm_toString, []), this, fld(this, f_BUILD_GAME)])),
            do(send(l_playerGameInput, jm_removeNonAIInputGameKeyEvents, [])),
            do(send(this, jm_addKeyInputListener, [l_playerGameInput]))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_addKeyInputListener, [l_playerGameInput],
    [nop,
        do(send(scall('JcGameKeyEventHandler', jm_getInstance, []), jm_addListenerForPlayer, [l_playerGameInput, send(l_playerGameInput, jm_getPlayerInputId, [])]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setGameCanvasStartListener, [l_gameCanvasStartListener],
    [nop,
        set(fld(this, f_gameCanvasStartListener), l_gameCanvasStartListener)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_loadState, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_LOAD)])),
        local(l_hashtable, send(this, jm_getLoadStateHashtable, [])),
        if(and(ne(l_hashtable, null), cmp(gt, send(l_hashtable, jm_size, []), 0)), [
            local(l_levelAsString, send(l_hashtable, jm_get, [sf('JcGameInfo', 'LEVEL_NAME')])),
            local(l_level, send(scall('JcInteger', jm_valueOf, [l_levelAsString]), jm_intValue, [])),
            local(l_gameInfo, send(fld(this, f_gameLayerManager), jm_getGameInfo, [])),
            do(send(l_gameInfo, jm_setCurrentLevel, [l_level]))], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getLoadStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonLabels), f_START_LABEL)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [fld(this, f_hashtable)])]), jm_toString, []), this, "getLoadStateHashtable"])),
        ret(fld(this, f_hashtable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setLoadStateHashtable, [l_hashtable],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonLabels), f_START_LABEL)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_hashtable])]), jm_toString, []), this, "setLoadStateHashtable"])),
        set(fld(this, f_hashtable), l_hashtable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getCurrentStateHashtable, [],
    [nop,
        local(l_hashtable, send(fld(this, f_stdUtil), jm_createHashtable, [])),
        local(l_level, send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getCurrentLevel, [])),
        do(send(l_hashtable, jm_put, [send(sf('JcGameInfo', 'LEVEL_NAME'), jm_toString, []), str(l_level)])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["End: "]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_hashtable])]), jm_toString, []), this, "getCurrentStateHashtable"])),
        ret(l_hashtable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_paintGameOver, [l_graphics],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_draw, [l_graphics],
    [nop,
        do(send(fld(this, f_colorFillPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_basicSetColorUtil), jm_setBasicColorP, [l_graphics, send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])),
        do(send(fld(this, f_gameSpecificPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_clear, [l_graphics],
    [nop,
        do(send(fld(this, f_colorFillPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_paint, [l_graphics],
    [nop,
        do(send(fld(this, f_myFontProcessor), jm_process, [l_graphics])),
        do(send(fld(this, f_baseGameStatistics), jm_nextRefresh, [])),
        do(send(this, jm_draw, [l_graphics])),
        do(send(fld(this, f_menuPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_progressPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_processEndLevelIntermissionGameState, [],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_nonBotPaint, [l_graphics],
    [nop,
        do(send(fld(this, f_endGamePaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_intermissionPaintable), jm_paint, [l_graphics])),
        do(send(this, jm_paintIntermission, [l_graphics])),
        do(send(fld(this, f_touchPaintable), jm_paint, [l_graphics]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_paintIntermission, [l_graphics],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_keyPressed, [l_keyCode],
    [nop,
        do(send(this, jm_keyPressedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_keyReleased, [l_keyCode],
    [nop,
        do(send(this, jm_keyReleasedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_keyRepeated, [l_keyCode],
    [nop,
        do(send(this, jm_keyRepeatedByDevice, [l_keyCode, 0]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_keyPressedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(fld(this, f_inputProcessor), jm_keyPressedByDevice, [l_keyCode, l_deviceId]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_keyRepeatedByDevice, [l_keyCode, l_deviceId],
    [nop,
        if(fld(this, f_isSingleKeyRepeatableProcessing), [
            do(send(fld(this, f_inputProcessor), jm_keyPressedByDevice, [l_keyCode, l_deviceId]))], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_keyReleasedByDevice, [l_keyCode, l_deviceId],
    [nop,
        do(send(fld(this, f_inputProcessor), jm_keyReleasedByDevice, [this, l_keyCode, l_deviceId]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_handleRawKey, [l_keyCode, l_deviceId, l_repeated],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_endProgress, [l_isProgress],
    [nop,
        local(l_portion, 30),
        if(and(l_isProgress, send(this, jm_isMainCanvas, [])), [
            local(l_myCommandsFactory, scall('JcMyCommandsFactory', jm_getInstance, [])),
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_start, [])),
            do(send(send(this, jm_getCustomCommandListener, []), jm_commandAction, [fld(l_myCommandsFactory, f_SET_DISPLAYABLE), l_progressCanvas])),
            set(l_portion, 4)], []),
        ret(l_portion)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_processPlayingGame, [],
    [nop,
        do(send(fld(this, f_cheatProcessor), jm_update, [])),
        do(send(send(fld(this, f_sensorGameUpdateProcessor), jm_getInputSensor, []), jm_update, [])),
        do(send(fld(this, f_gameInputProcessor), jm_process, [])),
        do(send(fld(this, f_gameLayerManager), jm_process, [])),
        do(send(fld(this, f_startIntermissionProcessor), jm_process, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_threadInit, [],
    [nop]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_processGame, [],
    [nop,
        do(sup(this, 'JcRunnableCanvas', jm_process, [])),
        if(scall('JcAllBinaryMediaManager', jm_update, []), [
            if(not(send(fld(this, f_primaryPlayerQueue), jm_process, [])), [
                do(send(fld(this, f_secondaryPlayerQueue), jm_process, []))], [])], []),
        do(send(fld(this, f_mainStateProcessor), jm_process, [])),
        do(send(fld(this, f_menuInputProcessor), jm_processInputList, [])),
        do(send(fld(this, f_endGameProcessor), jm_process, [])),
        do(send(fld(this, f_baseGameStatistics), jm_nextFrame, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_notifyDonePainting, [],
    [nop,
        block([do(this), 
            do(send(fld(this, f_threadObjectUtil), jm_notifyObject, [this]))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_shouldWait, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(scall('JcAndroidUtil', jm_isAndroid, []), [], [
            if(send(l_features, jm_isFeature, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL_2D)]), [], [
            if(send(l_features, jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), [
                local(l_openGLImageSpecificFactory, scall('JcOpenGLImageSpecificFactory', jm_getInstance, [])),
                while(fld(l_openGLImageSpecificFactory, f_updating), [
                    do(scall('JcThread', jm_sleep, [fld(this, f_YIELD_SLEEP)]))])], [])])])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
            local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Game Thread"])),
            do(send(this, jm_setCurrentThread, [])),
            do(send(this, jm_setRunning, [true])),
            if(eq(send(this, jm_getCustomCommandListener, []), sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER')), [
                do(scall('JcThread', jm_sleep, [fld(this, f_YIELD_SLEEP)]))], []),
            do(send(this, jm_shouldWait, [])),
            do(send(this, jm_threadInit, [])),
            if(eq(send(this, jm_getCustomCommandListener, []), sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER')), [
                do(scall('JcThread', jm_sleep, [fld(this, f_YIELD_SLEEP)]))], []),
            do(send(this, jm_open, [])),
            local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
            do(send(l_gameAdState, jm_init, [])),
            do(send(l_gameAdState, jm_setGameIsReady, [true])),
            do(send(fld(this, f_gameBehavior), jm_run, [this])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_run2, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(or(send(l_features, jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AS_GAME_THREAD)]), scall('JcJ2MEUtil', jm_isHTML, [])), [
            if(send(l_features, jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AS_GAME_THREAD)]), [
                do(send(fld(this, f_logUtil), jm_putF, [send(fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AS_GAME_THREAD), jm_getName, []), this, fld(fld(this, f_commonStrings), f_RUN)]))], []),
            if(scall('JcJ2MEUtil', jm_isHTML, []), [
                do(send(fld(this, f_logUtil), jm_putF, [fld(scall('JcGraphicsStrings', jm_getInstance, []), f_HTML), this, fld(fld(this, f_commonStrings), f_RUN)]))], []),
            local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
            do(send(l_currentDisplayableFactory, jm_setRunnable, [fld(this, f_gameRunnable)])),
            do(send(l_currentDisplayableFactory, jm_setDisplayable, [this])),
            do(send(scall('JcOpenGLThreadUtil', jm_getInstance, []), jm_onResume, []))], [
            if(send(l_features, jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)]), [
            do(send(fld(this, f_logUtil), jm_putF, [send(fld(fld(this, f_openGLFeatureFactory), f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS), jm_getName, []), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(scall('JcOpenGLThreadUtil', jm_getInstance, []), jm_onResume, [])),
            while(send(this, jm_isRunning, []), [
                do(send(this, jm_run3, []))]),
            do(send(this, jm_end, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["this thread", this, fld(fld(this, f_commonStrings), f_RUN)])),
            while(send(this, jm_isRunning, []), [
                do(send(this, jm_run3, []))]),
            do(send(this, jm_end, []))])])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_run3, [],
    [nop,
        do(send(fld(this, f_loopTimeHelper), jm_setStartTime, [send(fld(this, f_gameTickTimeDelayHelper), jm_setStartTime, [])])),
        do(send(fld(this, f_gameTickDisplayInfoSingleton), jm_update, [])),
        do(send(this, jm_processGame, [])),
        do(send(this, jm_processLoopSleep, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setRunning, [l_running],
    [nop,
        do(sup(this, 'JcRunnableCanvas', jm_setRunning, [l_running])),
        try([
            local(l_features, scall('JcFeatures', jm_getInstance, [])),
            if(l_running, [], [
                if(or(send(l_features, jm_isDefault, [fld(fld(this, f_openGLFeatureFactory), f_OPENGL)]), sf('JcSWTUtil', 'isSWT')), [
                    if(ne(send(send(fld(this, f_gameLayerManager), jm_getGameInfo, []), jm_getGameType, []), fld(fld(this, f_gameTypeFactory), f_BOT)), [
                        local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
                        do(send(l_currentDisplayableFactory, jm_clearRunnable, []))], []),
                    do(send(this, jm_end, []))], [])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(this, f_SET_RUNNING), l_e]))])], none)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_end, [],
    [nop,
        do(send(fld(this, f_screenCapture), jm_endRecording, [])),
        do(send(fld(this, f_baseGameStatistics), jm_add, [send(send(send(new('JcStringMaker', []), jm_append, [send(fld(this, f_baseGameStatistics), jm_toString, [])]), jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)]), jm_toString, [])])),
        do(send(fld(this, f_baseGameStatistics), jm_init, [])),
        do(send(fld(this, f_gameKeyEventHandler), jm_removeListener, [fld(this, f_cheatProcessor)])),
        do(send(this, jm_close, [])),
        do(send(this, jm_removeAllGameKeyInputListeners, [])),
        do(send(this, jm_endGameThread, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_endGameThread, [],
    [nop,
        do(send(scall('JcDisplayChangeEventHandler', jm_getInstance, []), jm_removeListener, [this])),
        do(send(scall('JcGameLevelDisplayChangeEventListenersFactory', jm_getInstance, []), jm_clear, [])),
        local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
        do(send(l_gameAdState, jm_notPlayingAdState, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_createHighScore, [l_score],
    [nop,
        local(l_gameInfo, send(fld(this, f_gameLayerManager), jm_getGameInfo, [])),
        ret(new('JcHighScore', [0, "NONE", new('JcGameInfo', [send(l_gameInfo, jm_getGameType, []), send(l_gameInfo, jm_getGameMode, []), fld(scall('JcPlayerTypesFactory', jm_getInstance, []), f_PLAYER_TYPE_ONE), 0, 0]), l_score]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setHighScore, [l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast],
    [nop,
        do(send(fld(this, f_gameBehavior), jm_setHighScore, [l_abeClientInformation, this, l_name, l_score, l_autoSubmit, l_isLast]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setHighScore2, [l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast],
    [nop,
        local(l_highScore, send(this, jm_createHighScore, [l_score])),
        local(l_textBox, new('JcHighScoreTextBox', [fld(this, f_highScoresFactoryInterface), fld(this, f_highScoresHelper), l_abeClientInformation, send(fld(this, f_gameLayerManager), jm_getGameInfo, []), send(this, jm_getCustomCommandListener, []), l_name, l_highScore, send(fld(this, f_gameLayerManager), jm_getBackgroundBasicColor, []), send(fld(this, f_gameLayerManager), jm_getForegroundBasicColor, [])])),
        if(l_isLast, [
            do(send(send(this, jm_getCustomCommandListener, []), jm_commandAction, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_SET_MENU_DISPLAYABLE), l_textBox]))], []),
        if(l_autoSubmit, [
            do(send(scall('JcSecondaryThreadPool', jm_getInstance, []), jm_runTask, [new('JcSaveHighScoreRunnable', [l_isLast, l_textBox])]))], [])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getGameStateTimeHelper, [],
    [nop,
        ret(fld(this, f_gameStateTimeHelper))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setInitialized, [l_initialized],
    [nop,
        set(fld(this, f_initialized), l_initialized)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isInitialized, [],
    [nop,
        ret(fld(this, f_initialized))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getSourceId, [],
    [nop,
        ret(sf('JcAllBinaryGameCanvas', 'id'))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setProgressPaintable, [l_paintable],
    [nop,
        set(fld(this, f_progressPaintable), l_paintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getStartIntermissionInterface, [],
    [nop,
        ret(fld(this, f_startIntermissionInterface))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getEndLevelIntermissionInterface, [],
    [nop,
        ret(fld(this, f_endLevelIntermissionInterface))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setTouchPaintableP, [l_paintable],
    [nop,
        set(fld(this, f_touchPaintable), l_paintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getTouchPaintableP, [],
    [nop,
        ret(fld(this, f_touchPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setEndGamePaintable, [l_endGamePaintable],
    [nop,
        set(fld(this, f_endGamePaintable), l_endGamePaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getEndGamePaintable, [],
    [nop,
        ret(fld(this, f_endGamePaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setIntermissionPaintable, [l_intermissionPaintable],
    [nop,
        set(fld(this, f_intermissionPaintable), l_intermissionPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getIntermissionPaintable, [],
    [nop,
        ret(fld(this, f_intermissionPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getEndGameInfoP, [],
    [nop,
        ret(fld(this, f_endGameInfo))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setHighScoresPaintable, [l_highScoresPaintable],
    [nop,
        set(fld(this, f_highScoresPaintable), l_highScoresPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getHighScoresPaintable, [],
    [nop,
        ret(fld(this, f_highScoresPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getRealHighScoresPaintable, [],
    [nop,
        ret(fld(this, f_realHighScoresPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_clearPlayerGameInputList, [],
    [nop,
        local(l_playerGameInput, null),
        for([local(l_index, bin(i, sub, send(fld(this, f_localPlayerGameInputList), jm_size, []), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(l_playerGameInput, send(fld(this, f_localPlayerGameInputList), jm_get, [l_index])),
            do(send(fld(this, f_gameKeyEventHandler), jm_removeListener, [l_playerGameInput]))]),
        do(send(fld(this, f_localPlayerGameInputList), jm_clear, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_addPlayerGameInput, [l_playerGameInput],
    [nop,
        do(send(fld(this, f_localPlayerGameInputList), jm_add, [l_playerGameInput]))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setMenuInputProcessor, [l_menuInputProcessor],
    [nop,
        set(fld(this, f_menuInputProcessor), l_menuInputProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getMenuInputProcessor, [],
    [nop,
        ret(fld(this, f_menuInputProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getMenuForm, [],
    [nop,
        ret(fld(this, f_menuForm))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setMenuForm, [l_menuForm],
    [nop,
        set(fld(this, f_menuForm), l_menuForm)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getStartLevel, [],
    [nop,
        ret(fld(this, f_startLevel))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setStartLevel, [l_startLevel],
    [nop,
        set(fld(this, f_startLevel), l_startLevel)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setTouchButtonsPaintable, [l_touchButtonsPaintable],
    [nop,
        set(fld(this, f_touchButtonsPaintable), l_touchButtonsPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getTouchButtonsPaintable, [],
    [nop,
        ret(fld(this, f_touchButtonsPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setGameInputProcessor, [l_gameInputProcessor],
    [nop,
        set(fld(this, f_gameInputProcessor), l_gameInputProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getGameInputProcessor, [],
    [nop,
        ret(fld(this, f_gameInputProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setEndGameProcessor, [l_endGameProcessor],
    [nop,
        set(fld(this, f_endGameProcessor), l_endGameProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getEndGameProcessor, [],
    [nop,
        ret(fld(this, f_endGameProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setEndGameStatePaintable, [l_endGameStatePaintable],
    [nop,
        set(fld(this, f_endGameStatePaintable), l_endGameStatePaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getEndGameStatePaintable, [],
    [nop,
        ret(fld(this, f_endGameStatePaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setNonBotPaintableP, [l_nonBotPaintable],
    [nop,
        set(fld(this, f_nonBotPaintable), l_nonBotPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getNonBotPaintableP, [],
    [nop,
        ret(fld(this, f_nonBotPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setStartIntermissionPaintable, [l_startIntermissionPaintable],
    [nop,
        set(fld(this, f_startIntermissionPaintable), l_startIntermissionPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getStartIntermissionPaintable, [],
    [nop,
        ret(fld(this, f_startIntermissionPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setMainStateProcessor, [l_mainStateProcessor],
    [nop,
        set(fld(this, f_mainStateProcessor), l_mainStateProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getMainStateProcessor, [],
    [nop,
        ret(fld(this, f_mainStateProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setProcessGameProcessor, [l_processGameProcessor],
    [nop,
        set(fld(this, f_processGameProcessor), l_processGameProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getProcessGameProcessor, [],
    [nop,
        ret(fld(this, f_processGameProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setOpenMenuPaintable, [l_openMenuPaintable],
    [nop,
        set(fld(this, f_openMenuPaintable), l_openMenuPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getOpenMenuPaintable, [],
    [nop,
        ret(fld(this, f_openMenuPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setPopupMenuInputProcessor, [l_popupMenuInputProcessor],
    [nop,
        set(fld(this, f_popupMenuInputProcessor), l_popupMenuInputProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getPopupMenuInputProcessor, [],
    [nop,
        ret(fld(this, f_popupMenuInputProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getSensorGameUpdateProcessor, [],
    [nop,
        ret(fld(this, f_sensorGameUpdateProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getRawGameInputProcessor, [],
    [nop,
        ret(fld(this, f_rawGameInputProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getRawInputProcessor, [],
    [nop,
        ret(fld(this, f_rawInputProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setInputProcessor, [l_inputProcessor],
    [nop,
        set(fld(this, f_inputProcessor), l_inputProcessor)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getInputProcessor, [],
    [nop,
        ret(fld(this, f_inputProcessor))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setMenuPaintable, [l_menuPaintable],
    [nop,
        set(fld(this, f_menuPaintable), l_menuPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getMenuPaintable, [],
    [nop,
        ret(fld(this, f_menuPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setFormPaintable, [l_formPaintable],
    [nop,
        set(fld(this, f_formPaintable), l_formPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getFormPaintable, [],
    [nop,
        ret(fld(this, f_formPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_setGameSpecificPaintableP, [l_gameSpecificPaintable],
    [nop,
        set(fld(this, f_gameSpecificPaintable), l_gameSpecificPaintable)]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getGameSpecificPaintableP, [],
    [nop,
        ret(fld(this, f_gameSpecificPaintable))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isSingleThread, [],
    [nop,
        ret(or(send(scall('JcOpenGLFeatureUtil', jm_getInstance, []), jm_isAnyThreed, []), sf('JcSWTUtil', 'isSWT')))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isRunningInAnotherThread, [],
    [nop,
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        local(l_openGLFeatureFactory, scall('JcOpenGLFeatureFactory', jm_getInstance, [])),
        if(send(l_features, jm_isDefault, [fld(l_openGLFeatureFactory, f_OPENGL_AS_GAME_THREAD)]), [
            ret(true)], [
            ret(send(this, jm_isRunning, []))])]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getType, [],
    [nop,
        ret(sf('JcAllBinaryGameCanvas', 'TYPE'))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_getTitle, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_getTitle, []))]).

    
jmethod('JcAllBinaryGameCanvas', i, jm_isPaused, [],
    [nop,
        ret(sup(this, 'JcRunnableCanvas', jm_isPaused, []))]).

