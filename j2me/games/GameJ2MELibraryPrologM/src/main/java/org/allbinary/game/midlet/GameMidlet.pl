% Generated Code Do Not Modify

jclass('JcGameMidlet', 'JcProgressMidlet', ['JcCommandListener'], [f_enumerationUtil = null, f_basicColorFactory = null, f_features = null, f_midletStrings = null, f_myCommandsFactory = null, f_gameStrings = null, f_gameAdStateFactory = null, f_gameStateFactory = null, f_tsUtil = null, f_DISPLAYABLE = null, f_COMMAND_NAME = null, f_NO_COMMAND = null, f_NO_DISPLAYABLE = null, f_COMMAND_ACTION = null, f_PAUSE_APP_BACKGROUND = null, f_UN_PAUSE_APP_BACKGROUND = null, f_aboutCommandProcessor = null, f_webCommandProcessor = null, f_gameMidletStateFactory = null, f_gameStartTimeHelper = null, f_fullScreenUtil = null, f_debugInterface = null, f_allbinaryGameCanvasRunnableInterface = null, f_thread = null, f_loadGameForm = null, f_isFullScreen = false, f_resized_GameMidlet = false, f_startedBefore = false], [], 'org.allbinary.game.midlet', class).

jmethod('JcGameMidlet', s, jclinit, [],
    [nop,
        do(scall('JcProgressMidlet', jclinit, []))]).

    
jmethod('JcGameMidlet', s, jnew, [l_clientInformationFactory],
    [ret(alloc('JcGameMidlet', jinit_JcGameMidlet, [l_clientInformationFactory], false))]).

jmethod('JcGameMidlet', i, jinit_JcGameMidlet, [l_clientInformationFactory],
    [nop,
        do(nv(this, 'JcProgressMidlet', jinit_JcProgressMidlet, [l_clientInformationFactory])),
        set(fld(this, f_enumerationUtil), scall('JcEnumerationUtil', jm_getInstance, [])),
        set(fld(this, f_basicColorFactory), scall('JcBasicColorFactory', jm_getInstance, [])),
        set(fld(this, f_features), scall('JcFeatures', jm_getInstance, [])),
        set(fld(this, f_midletStrings), scall('JcMidletStrings', jm_getInstance, [])),
        set(fld(this, f_myCommandsFactory), scall('JcMyCommandsFactory', jm_getInstance, [])),
        set(fld(this, f_gameStrings), scall('JcGameStrings', jm_getInstance, [])),
        set(fld(this, f_gameAdStateFactory), scall('JcGameAdStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, [])),
        set(fld(this, f_DISPLAYABLE), " Displayable: "),
        set(fld(this, f_COMMAND_NAME), "command Name/Label: "),
        set(fld(this, f_NO_COMMAND), "No Command"),
        set(fld(this, f_NO_DISPLAYABLE), "No Displayable"),
        set(fld(this, f_COMMAND_ACTION), send(send(send(new('JcStringMaker', []), jm_append, ["GameMidlet::"]), jm_append, [fld(fld(this, f_midletStrings), f_COMMAND_ACTION)]), jm_toString, [])),
        set(fld(this, f_PAUSE_APP_BACKGROUND), "pauseAppBackground"),
        set(fld(this, f_UN_PAUSE_APP_BACKGROUND), "unPauseAppBackground"),
        set(fld(this, f_aboutCommandProcessor), scall('JcAboutCommandProcessor', jm_getInstance, [])),
        set(fld(this, f_webCommandProcessor), scall('JcWebCommandProcessor', jm_getInstance, [])),
        set(fld(this, f_gameMidletStateFactory), scall('JcGameMidletStateFactory', jm_getInstance, [])),
        set(fld(this, f_gameStartTimeHelper), new('JcTimeDelayHelper', [240])),
        set(fld(this, f_fullScreenUtil), scall('JcFullScreenUtil', jm_getInstance, [])),
        set(fld(this, f_allbinaryGameCanvasRunnableInterface), sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')),
        set(fld(this, f_thread), sf('JcNullThread', 'NULL_THREAD')),
        set(fld(this, f_startedBefore), false),
        do(send(scall('JcSmallIntegerSingletonFactory', jm_getInstance, []), jm_initWithRange, [0x291, 6])),
        set(fld(this, f_loadGameForm), scall('JcCommandForm', jm_getNullCommandForm, [])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_init, [this])),
        do(send(scall('JcGameFeatureEventHandler', jm_getInstance, []), jm_addListenerInterface, [scall('JcChangedGameFeatureListener', jm_getInstance, [])])),
        do(send(scall('JcGamePersistanceSingleton', jm_getInstance, []), jm_clear, [])),
        set(fld(this, f_debugInterface), scall('JcDebugFactory', jm_getInstance, [])),
        do(send(this, jm_init, []))]).

    
jmethod('JcGameMidlet', i, jm_init, [],
    [nop]).

    
jmethod('JcGameMidlet', i, jm_setDemo, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcGameMidlet', i, jm_createGame, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcGameMidlet', i, jm_mediaShutdown, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcGameMidlet', i, jm_stopAll, [],
    [nop]).

    
jmethod('JcGameMidlet', i, jm_pauseApp, [],
    [nop,
        do(send(this, jm_pauseAppBackground, [true])),
        local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
        do(send(send(l_gameAdState, jm_getAdvertisements, []), jm_stopAll, []))]).

    
jmethod('JcGameMidlet', i, jm_pauseAppBackground, [l_background],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_PAUSE_APP_BACKGROUND)])),
        if(ne(fld(this, f_allbinaryGameCanvasRunnableInterface), sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')), [
            do(send(fld(this, f_allbinaryGameCanvasRunnableInterface), jm_pause, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["<<<<<< Null", this, fld(this, f_PAUSE_APP_BACKGROUND)]))]),
        do(send(scall('JcAllBinarySensorManager', jm_getInstance, []), jm_shutdown, []))]).

    
jmethod('JcGameMidlet', i, jm_unPauseApp, [],
    [nop,
        do(send(this, jm_unPauseAppBackground, [true])),
        local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
        do(send(send(l_gameAdState, jm_getAdvertisements, []), jm_startAll, []))]).

    
jmethod('JcGameMidlet', i, jm_unPauseAppBackground, [l_background],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(this, f_UN_PAUSE_APP_BACKGROUND)])),
        do(send(scall('JcAllBinarySensorManager', jm_getInstance, []), jm_init, [])),
        local(l_gameCanvasRunnableInterface, fld(this, f_allbinaryGameCanvasRunnableInterface)),
        if(ne(l_gameCanvasRunnableInterface, sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')), [
            do(send(l_gameCanvasRunnableInterface, jm_unPause, []))], [
            do(send(fld(this, f_logUtil), jm_putF, ["<<<<<< Null", this, fld(this, f_UN_PAUSE_APP_BACKGROUND)]))])]).

    
jmethod('JcGameMidlet', i, jm_destroyAppInRunnable, [l_unconditional, l_isProgress],
    [nop,
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        if(l_isProgress, [
            do(send(l_progressCanvas, jm_start, [])),
            do(send(this, jm_commandAction, [fld(fld(this, f_myCommandsFactory), f_SET_DISPLAYABLE), l_progressCanvas]))], []),
        do(send(this, jm_destroyApp, [l_unconditional])),
        if(l_isProgress, [
            do(send(l_progressCanvas, jm_end, []))], [])]).

    
jmethod('JcGameMidlet', i, jm_destroyApp, [l_unconditional],
    [nop,
        local(l_METHOD_NAME, "GameMidlet::destroyApp"),
        try([
            do(scall('JcPreLogUtil', jm_put, [send(scall('JcGameStatisticsFactory', jm_getInstance, []), jm_toString, []), this, l_METHOD_NAME])),
            local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
            do(send(send(l_gameAdState, jm_getAdvertisements, []), jm_stopAll, [])),
            if(not(send(this, jm_isDestroyed, [])), [
                do(send(this, jm_stopGameCanvasRunnableInterface, [])),
                do(send(this, jm_setGameCanvasRunnableInterface, [sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')])),
                do(send(this, jm_mediaShutdown, []))], [
                do(send(fld(this, f_logUtil), jm_putF, ["Midlet Managment Error: Midlet Should Only Be Destroyed Once", this, l_METHOD_NAME]))]),
            do(sup(this, 'JcProgressMidlet', jm_destroyApp, [true])),
            do(scall('JcPreLogUtil', jm_put, [fld(fld(this, f_commonStrings), f_END), this, l_METHOD_NAME]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, l_METHOD_NAME, l_e]))])], none),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, l_METHOD_NAME]))]).

    
jmethod('JcGameMidlet', i, jm_startApp, [],
    [nop,
        try([
            local(l_gameAdState, send(fld(this, f_gameAdStateFactory), jm_getCurrentInstance, [])),
            do(send(send(l_gameAdState, jm_getAdvertisements, []), jm_startAll, [])),
            local(l_START_APP, "startApp"),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, l_START_APP])),
            local(l_gameCanvasRunnableInterface, fld(this, f_allbinaryGameCanvasRunnableInterface)),
            if(eq(l_gameCanvasRunnableInterface, sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')), [
                do(send(fld(this, f_gameMidletStateFactory), jm_setCurrentGameState, [fld(fld(this, f_gameStateFactory), f_NO_GAME_STATE)])),
                do(send(this, jm_setDemo, []))], [
                do(send(fld(this, f_logUtil), jm_putF, ["GameCanvasRunnableInterface is available", this, l_START_APP])),
                if(eq(l_gameCanvasRunnableInterface, send(this, jm_getCurrentDisplayable, [])), [
                    do(send(this, jm_unPauseAppBackground, [false]))], [
                    do(send(fld(this, f_logUtil), jm_putF, ["GameCanvasRunnableInterface is not current displayable", this, l_START_APP]))])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "startApp", l_e])),
            do(send(this, jm_destroyApp, [false])),
            do(send(this, jm_notifyDestroyed, []))])], none)]).

    
jmethod('JcGameMidlet', i, jm_commandAction, [l_command, l_displayable],
    [nop,
        try([
            local(l_displayableAsString, fld(this, f_NO_DISPLAYABLE)),
            if(ne(l_displayable, null), [
                set(l_displayableAsString, send(l_displayable, jm_toString, []))], []),
            local(l_label, fld(this, f_NO_COMMAND)),
            if(ne(l_command, null), [
                set(l_label, send(l_command, jm_getLabel, []))], []),
            do(scall('JcPreLogUtil', jm_put, [send(send(send(send(send(new('JcStringMaker', []), jm_append, [fld(this, f_COMMAND_NAME)]), jm_append, [l_label]), jm_append, [fld(this, f_DISPLAYABLE)]), jm_append, [l_displayableAsString]), jm_toString, []), this, fld(this, f_COMMAND_ACTION)])),
            local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
            local(l_allbinaryGameCanvasRunnableInterface, fld(this, f_allbinaryGameCanvasRunnableInterface)),
            local(l_gameCanvasRunnableInterface, l_allbinaryGameCanvasRunnableInterface),
            if(eq(l_command, fld(l_gameCommandsFactory, f_SHOW_GAME_CANVAS)), [
                if(and(ne(send(send(this, jm_getDisplay, []), jm_getCurrent, []), l_gameCanvasRunnableInterface), ne(send(l_allbinaryGameCanvasRunnableInterface, jm_getType, []), send(sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'), jm_getType, []))), [
                    do(send(this, jm_setDisplay, [l_gameCanvasRunnableInterface]))], []),
                do(send(this, jm_unPauseAppBackground, [false]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS)), [
                local(l_menuListener, l_displayable),
                do(send(l_menuListener, jm_close, [])),
                do(send(this, jm_setDisplay, [l_gameCanvasRunnableInterface])),
                do(send(this, jm_unPauseAppBackground, [false]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_EXIT_COMMAND)), [
                if(eq(send(send(scall('JcGameMidletEventHandler', jm_getInstance, []), jm_getEventListenerInterfaceListP, []), jm_size, []), 0), [
                    do(send(this, jm_exitProgress, [true]))], []),
                do(send(scall('JcGameMidletEventHandler', jm_getInstance, []), jm_fireEvent, [new('JcDemoGameMidletEvent', [this, fld(scall('JcDemoGameMidletStateFactory', jm_getInstance, []), f_NONE)])]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_EXIT_WITHOUT_PROGRESS_COMMAND)), [
                do(send(this, jm_exitProgress, [false]))], [
                if(or(or(eq(l_command, fld(l_gameCommandsFactory, f_START_COMMAND)), eq(l_command, fld(l_gameCommandsFactory, f_RESTART_COMMAND))), eq(l_command, fld(l_gameCommandsFactory, f_CONTINUE_COMMAND))), [
                if(or(ne(send(fld(this, f_gameMidletStateFactory), jm_getCurrentGameState, []), fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE)), eq(l_command, fld(l_gameCommandsFactory, f_RESTART_COMMAND))), [
                    if(send(fld(this, f_gameStartTimeHelper), jm_isTimeTNT, []), [
                        if(and(eq(l_command, fld(l_gameCommandsFactory, f_START_COMMAND)), send(this, jm_isDemoLoading, [])), [
                            do(send(fld(this, f_logUtil), jm_putF, ["Trying to Start Game Before Loading Complete", this, fld(fld(this, f_midletStrings), f_COMMAND_ACTION)]))], [
                            set(fld(this, f_startedBefore), true),
                            do(send(this, jm_createGame, [])),
                            do(send(fld(this, f_gameMidletStateFactory), jm_setCurrentGameState, [fld(fld(this, f_gameStateFactory), f_PLAYING_GAME_STATE)]))])], [
                        do(send(fld(this, f_logUtil), jm_putF, ["Starting Game Too Often", this, fld(fld(this, f_midletStrings), f_COMMAND_ACTION)]))])], [
                    do(send(fld(this, f_logUtil), jm_putF, ["Already in playing state", this, fld(this, f_COMMAND_ACTION)]))])], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_BUY_COMMAND)), [
                local(l_inApplicationPurchaseFactory, scall('JcInApplicationPurchaseFactory', jm_getInstance, [])),
                local(l_list, send(scall('JcLockableFeatureFactory', jm_getInstance, []), jm_getList, [])),
                local(l_lockableFeature, send(l_list, jm_get, [0])),
                if(and(cmp(gt, send(l_list, jm_size, []), 0), not(send(l_inApplicationPurchaseFactory, jm_isPurchased, [l_lockableFeature]))), [
                    do(send(l_inApplicationPurchaseFactory, jm_purchase, [l_lockableFeature]))], [
                    do(send(scall('JcTextNotificationUtil', jm_getInstance, []), jm_fireSuccess, ["Already Purchased"]))])], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_QUIT_COMMAND)), [
                if(send(fld(this, f_gameStartTimeHelper), jm_isTimeTNT, []), [
                    if(inst(l_displayable, 'JcHighScoreTextBox'), [
                        local(l_menuListener, l_displayable),
                        do(send(l_menuListener, jm_close, []))], []),
                    do(send(this, jm_stopGameCanvasRunnableInterface, [])),
                    do(send(fld(this, f_gameMidletStateFactory), jm_setCurrentGameState, [fld(fld(this, f_gameStateFactory), f_NO_GAME_STATE)])),
                    do(send(this, jm_setDemo, []))], [])], [
                if(eq(l_command, fld(fld(this, f_myCommandsFactory), f_RESUME_COMMAND)), [
                do(send(this, jm_unPauseAppBackground, [false]))], [
                if(eq(l_command, fld(fld(this, f_myCommandsFactory), f_PAUSE_COMMAND)), [
                do(send(this, jm_pauseAppBackground, [false]))], [
                if(eq(l_command, fld(fld(this, f_myCommandsFactory), f_SET_DISPLAYABLE)), [
                do(send(this, jm_pauseAppBackground, [false])),
                do(send(this, jm_setDisplay, [l_displayable]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE)), [
                do(send(this, jm_pauseAppBackground, [false])),
                local(l_menuListener, l_displayable),
                do(send(l_menuListener, jm_open, [])),
                do(send(this, jm_setDisplay, [l_displayable]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_START_TRACE)), [
                do(send(fld(this, f_debugInterface), jm_start, [])),
                local(l_gameCanvas, l_allbinaryGameCanvasRunnableInterface),
                do(send(l_gameCanvas, jm_addCommand, [fld(l_gameCommandsFactory, f_STOP_TRACE)])),
                do(send(l_gameCanvas, jm_removeCommand, [fld(l_gameCommandsFactory, f_START_TRACE)]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_STOP_TRACE)), [
                do(send(this, jm_pauseAppBackground, [false])),
                do(send(fld(this, f_debugInterface), jm_stop, [])),
                do(send(this, jm_unPauseAppBackground, [false])),
                local(l_gameCanvas, l_allbinaryGameCanvasRunnableInterface),
                do(send(l_gameCanvas, jm_addCommand, [fld(l_gameCommandsFactory, f_START_TRACE)])),
                do(send(l_gameCanvas, jm_removeCommand, [fld(l_gameCommandsFactory, f_STOP_TRACE)]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_DEFAULT_OPTIONS)), [
                local(l_tempDisplayable, l_displayable),
                if(inst(l_tempDisplayable, 'JcGameOptionsForm'), [
                    do(send(scall('JcGameFeatureFormUtil', jm_getInstance, []), jm_setDefault, [l_tempDisplayable]))], [])], [
                if(eq(l_command, sf('JcGameInputMappingInstructionsCanvas', 'DISPLAY')), [
                local(l_tempDisplayable, l_displayable),
                if(inst(l_tempDisplayable, 'JcGameInputMappingCanvas'), [
                    local(l_gameInputMappingCanvas, l_tempDisplayable),
                    do(send(l_gameInputMappingCanvas, jm_update, []))], []),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), send(this, jm_getInputMappingInstructionsCanvas, [])]))], [
                if(send(scall('JcHighScoreCommandsFactory', jm_getInstance, []), jm_isHighScoreCommand, [l_command]), [
                local(l_tempDisplayable, l_displayable),
                if(inst(l_tempDisplayable, 'JcHighScoresCanvas'), [
                    local(l_highScoresCanvas, l_tempDisplayable),
                    do(send(l_highScoresCanvas, jm_updateCommand, [l_command]))], [])], [
                if(eq(l_command, fld(scall('JcHighScoreCommands', jm_getInstance, []), f_DISPLAY)), [
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), send(this, jm_createHighScoresCanvas, [])]))], [
                if(eq(l_command, sf('JcGameInputMappingInstructionsCanvas', 'CLOSE')), [
                local(l_menuListener, l_displayable),
                do(send(l_menuListener, jm_close, [])),
                do(send(this, jm_commandAction, [sf('JcGameInputMappingCanvas', 'DISPLAY'), sf('JcNullCanvas', 'NULL_CANVAS')]))], [
                if(eq(l_command, sf('JcGameInputMappingCanvas', 'DISPLAY')), [
                if(scall('JcJ2MEUtil', jm_isHTML, []), [
                    do(send(this, jm_pauseAppBackground, [false]))], []),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), send(this, jm_getInputMappingCanvas, [])]))], [
                if(eq(l_command, sf('JcGameInputMappingCanvas', 'DEFAULT')), [
                local(l_tempDisplayable, l_displayable),
                if(inst(l_tempDisplayable, 'JcGameInputMappingCanvas'), [
                    local(l_gameInputMappingCanvas, l_tempDisplayable),
                    do(send(l_gameInputMappingCanvas, jm_setDefault, []))], [])], [
                if(eq(l_command, sf('JcInGameOptionsForm', 'DISPLAY')), [
                do(send(this, jm_pauseAppBackground, [false])),
                local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
                do(send(l_progressCanvas, jm_addNormalPortion, [50, "In Game Options"])),
                local(l_layerManager, send(this, jm_createGameLayerManager, [])),
                local(l_inGameOptionsFormFactory, scall('JcInGameOptionsFormFactory', jm_getInstance, [])),
                do(send(l_inGameOptionsFormFactory, jm_init, [this, new('JcInGameFeatures', []), "Options In Game", send(l_layerManager, jm_getBackgroundBasicColor, []), send(l_layerManager, jm_getForegroundBasicColor, [])])),
                local(l_inGameOptionsForm, send(l_inGameOptionsFormFactory, jm_get, [])),
                do(send(l_inGameOptionsForm, jm_setItemStateListener, [l_allbinaryGameCanvasRunnableInterface])),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), l_inGameOptionsForm]))], [
                if(eq(l_command, sf('JcInGameOptionsForm', 'DEFAULT')), [
                local(l_inGameOptionsForm, send(scall('JcInGameOptionsFormFactory', jm_getInstance, []), jm_get, [])),
                do(send(scall('JcGameFeatureFormUtil', jm_getInstance, []), jm_setDefault, [l_inGameOptionsForm]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_DISPLAY_OPTIONS)), [
                do(scall('JcAllBinaryMediaManager', jm_setMuted, [true])),
                do(send(this, jm_stopAll, [])),
                local(l_mainFeatureFactory, scall('JcMainFeatureFactory', jm_getInstance, [])),
                set(fld(this, f_isFullScreen), send(fld(this, f_features), jm_isFeature, [fld(l_mainFeatureFactory, f_FULL_SCREEN)])),
                do(send(scall('JcResizableListenerHandler', jm_getInstance, []), jm_fireEvent, [true])),
                do(send(this, jm_setResized, [false])),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), send(this, jm_getGameOptionsForm, [])]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_CLOSE_OPTIONS)), [
                do(send(scall('JcResizableListenerHandler', jm_getInstance, []), jm_fireEvent, [false])),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS), l_displayable])),
                local(l_stringBuffer, new('JcStringMaker', [])),
                do(send(l_stringBuffer, jm_append, ["Close isFullScreen/change: "])),
                do(send(l_stringBuffer, jm_appendboolean, [fld(this, f_isFullScreen)])),
                do(send(l_stringBuffer, jm_appendboolean, [send(fld(this, f_fullScreenUtil), jm_isScreenChange, [fld(this, f_isFullScreen)])])),
                do(send(l_stringBuffer, jm_append, [" isResized: "])),
                do(send(l_stringBuffer, jm_appendboolean, [send(this, jm_isResized, [])])),
                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, fld(this, f_COMMAND_ACTION)])),
                if(or(send(this, jm_isResized, []), send(fld(this, f_fullScreenUtil), jm_isScreenChange, [fld(this, f_isFullScreen)])), [
                    do(send(this, jm_updateFullScreen, []))], []),
                do(scall('JcAllBinaryMediaManager', jm_setMuted, [false]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_DISPLAY_LOAD_FORM)), [
                do(send(this, jm_pauseAppBackground, [false])),
                local(l_keyValuePersistance, scall('JcGamePersistanceSingleton', jm_getInstance, [])),
                do(send(l_keyValuePersistance, jm_clear, [])),
                do(send(l_keyValuePersistance, jm_loadAll, [fld(this, f_abeClientInformation)])),
                if(eq(send(this, jm_getLoadGameForm, []), scall('JcCommandForm', jm_getNullCommandForm, [])), [
                    local(l_layerManager, send(this, jm_createGameLayerManager, [])),
                    do(send(this, jm_setLoadGameForm, [new('JcLoadGameForm', [this, "Load Game", send(l_layerManager, jm_getBackgroundBasicColor, []), send(l_layerManager, jm_getForegroundBasicColor, [])])]))], [
                    do(send(send(this, jm_getLoadGameForm, []), jm_update, []))]),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), send(this, jm_getLoadGameForm, [])]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_LOAD_FILE)), [
                local(l_loadGameForm, send(this, jm_getLoadGameForm, [])),
                local(l_index, send(l_loadGameForm, jm_getSelectedId, [])),
                if(ne(l_index, neg(i, 1)), [
                    local(l_keyValuePersistance, scall('JcGamePersistanceSingleton', jm_getInstance, [])),
                    do(send(this, jm_setStartStateHashtable, [send(l_keyValuePersistance, jm_get, [l_index])])),
                    local(l_menuListener, send(this, jm_getLoadGameForm, [])),
                    do(send(l_menuListener, jm_close, [])),
                    do(scall('JcPreLogUtil', jm_put, [send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_toString, []), this, fld(this, f_COMMAND_ACTION)])),
                    do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_START_COMMAND), sf('JcNullCanvas', 'NULL_CANVAS')])),
                    do(scall('JcPreLogUtil', jm_put, [send(scall('JcBasicMotionGesturesHandler', jm_getInstance, []), jm_toString, []), this, fld(this, f_COMMAND_ACTION)]))], [])], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_DELETE_FILE)), [
                local(l_loadGameForm, send(this, jm_getLoadGameForm, [])),
                local(l_index, send(l_loadGameForm, jm_getSelectedText, [])),
                if(ne(l_index, neg(i, 1)), [
                    local(l_keyValuePersistance, scall('JcGamePersistanceSingleton', jm_getInstance, [])),
                    do(send(l_keyValuePersistance, jm_delete, [fld(this, f_abeClientInformation), l_index])),
                    do(send(l_keyValuePersistance, jm_clear, [])),
                    do(send(l_keyValuePersistance, jm_loadAllSize, [fld(this, f_abeClientInformation), 1])),
                    do(send(send(this, jm_getLoadGameForm, []), jm_update, []))], [])], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_SAVE)), [
                local(l_keyValuePersistance, scall('JcGamePersistanceSingleton', jm_getInstance, [])),
                do(send(this, jm_pauseAppBackground, [false])),
                do(send(l_keyValuePersistance, jm_save, [fld(this, f_abeClientInformation), send(this, jm_getCurrentStateHashtable, [])])),
                do(send(this, jm_unPauseAppBackground, [false]))], [
                if(eq(l_command, sf('JcHighScoreUtil', 'SUBMIT_TEXTBOX_COMMAND')), [
                do(send(fld(this, f_logUtil), jm_putF, ["Submitted Score", this, fld(this, f_COMMAND_ACTION)])),
                if(inst(l_displayable, 'JcHighScoreTextBox'), [
                    local(l_highScoreTextBox, l_displayable),
                    set(fld(l_highScoreTextBox, f_submitted), true)], []),
                do(send(l_allbinaryGameCanvasRunnableInterface, jm_setHighScoreSubmitted, [true])),
                do(send(this, jm_commandAction, [fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS), l_displayable]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_DISPLAY_ABOUT)), [
                do(send(fld(this, f_aboutCommandProcessor), jm_process, [this, fld(l_gameCommandsFactory, f_SET_MENU_DISPLAYABLE), send(this, jm_getAboutCanvas, [])]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_OPEN_WEB_URL)), [
                do(send(fld(this, f_webCommandProcessor), jm_process, [this, fld(l_gameCommandsFactory, f_OPEN_WEB_URL), sf('JcNullCanvas', 'NULL_CANVAS')]))], [
                if(eq(l_command, fld(l_gameCommandsFactory, f_TOGGLE_KEYBOARD)), [
                local(l_virtualKeyboardEventHandler, scall('JcVirtualKeyboardEventHandler', jm_getInstance, [])),
                do(send(l_virtualKeyboardEventHandler, jm_fireEvent, [fld(l_virtualKeyboardEventHandler, f_SHOW_EVENT)]))], [
                if(eq(send(fld(this, f_tsUtil), jm_compareTo, [send(l_command, jm_getLabel, []), send(fld(l_gameCommandsFactory, f_TOGGLE_FULLSCREEN), jm_getLabel, [])]), 0), [
                local(l_mainFeatureFactory, scall('JcMainFeatureFactory', jm_getInstance, [])),
                local(l_isFullScreen, send(fld(this, f_features), jm_isFeature, [fld(l_mainFeatureFactory, f_FULL_SCREEN)])),
                if(l_isFullScreen, [
                    do(send(fld(this, f_features), jm_removeDefault, [fld(l_mainFeatureFactory, f_FULL_SCREEN)]))], [
                    do(send(fld(this, f_features), jm_addDefault, [fld(l_mainFeatureFactory, f_FULL_SCREEN)]))]),
                do(send(this, jm_updateFullScreen, []))], [])])])])])])])])])])])])])])])])])])])])])])])])])])])])])])])])])], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_EXCEPTION_LABEL)]), jm_append, [send(l_command, jm_getLabel, [])]), jm_toString, []), this, fld(fld(this, f_midletStrings), f_COMMAND_ACTION), l_e])),
            if(ne(l_command, fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_EXIT_COMMAND)), [
                do(send(this, jm_exitProgress, [false]))], [])])], none)]).

    
jmethod('JcGameMidlet', i, jm_updateFullScreen, [],
    [nop,
        local(l_mainFeatureFactory, scall('JcMainFeatureFactory', jm_getInstance, [])),
        local(l_isFullScreen, send(fld(this, f_features), jm_isFeature, [fld(l_mainFeatureFactory, f_FULL_SCREEN)])),
        local(l_displayable, send(send(this, jm_getDisplay, []), jm_getCurrent, [])),
        if(inst(l_displayable, 'JcCanvas'), [
            local(l_canvas, l_displayable),
            do(send(l_canvas, jm_setFullScreenMode, [l_isFullScreen]))], [])]).

    
jmethod('JcGameMidlet', i, jm_onEvent, [l_eventObject],
    [nop,
        do(scall('JcForcedLogUtil', jm_log, [fld(scall('JcEventStrings', jm_getInstance, []), f_PERFORMANCE_MESSAGE), this]))]).

    
jmethod('JcGameMidlet', i, jm_getInputMappingInstructionsCanvas, [],
    [nop,
        ret(new('JcGameInputMappingInstructionsCanvas', [this, send(this, jm_createGameLayerManager, [])]))]).

    
jmethod('JcGameMidlet', i, jm_getInputMappingCanvas, [],
    [nop,
        ret(new('JcGameInputMappingCanvas', [fld(this, f_abeClientInformation), this, send(this, jm_createGameLayerManager, []), send(this, jm_getHelpPaintable, [])]))]).

    
jmethod('JcGameMidlet', i, jm_getAboutCanvas, [],
    [nop,
        ret(new('JcBasicPaintablesCanvas', [this, fld(scall('JcCanvasStrings', jm_getInstance, []), f_ABOUT), send(this, jm_createGameLayerManager, []), fld(scall('JcAboutPaintableFactory', jm_getInstance, []), f_paintableArray)]))]).

    
jmethod('JcGameMidlet', i, jm_getHelpPaintable, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcGameMidlet', i, jm_createHighScoresCanvas, [],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcGameMidlet', i, jm_startGameCanvasRunnableInterface, [],
    [nop,
        local(l_threadFactoryUtil, scall('JcThreadFactoryUtil', jm_getInstance, [])),
        set(fld(this, f_thread), send(l_threadFactoryUtil, jm_getInstanceGameCanvasRunnable, [fld(this, f_allbinaryGameCanvasRunnableInterface)])),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Thread Priority: "]), jm_appendint, [send(fld(this, f_thread), jm_getPriority, [])]), jm_toString, []), this, "startGameCanvasRunnableInterface"])),
        do(send(fld(this, f_allbinaryGameCanvasRunnableInterface), jm_setThread, [fld(this, f_thread)])),
        do(send(l_threadFactoryUtil, jm_start, [fld(this, f_thread)]))]).

    
jmethod('JcGameMidlet', i, jm_stopGameCanvasRunnableInterface, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_gameStrings), f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)])),
        do(send(scall('JcGameNotificationEventHandler', jm_getInstance, []), jm_removeAllListeners, [])),
        do(send(scall('JcColorChangeEventHandler', jm_getInstance, []), jm_removeAllListeners, [])),
        do(scall('JcGameEventHandlerUtil', jm_removeAllListeners, [])),
        local(l_gameCanvasRunnableInterface, fld(this, f_allbinaryGameCanvasRunnableInterface)),
        if(ne(l_gameCanvasRunnableInterface, sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')), [
            do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["Set Running False: "]), jm_append, [send(l_gameCanvasRunnableInterface, jm_toString, [])]), jm_toString, []), this, fld(fld(this, f_gameStrings), f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)])),
            do(send(l_gameCanvasRunnableInterface, jm_setRunning, [false]))], [
            do(send(fld(this, f_logUtil), jm_putF, ["StopGame - Could Not Stop", this, fld(fld(this, f_gameStrings), f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)]))]),
        do(send(scall('JcThreadUtil', jm_getInstance, []), jm_join, [fld(this, f_thread)])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        if(send(fld(this, f_features), jm_isFeature, [fld(scall('JcMainFeatureFactory', jm_getInstance, []), f_LOAD_ALL)]), [
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Stopped Game Runnable"]))], [
            do(send(l_progressCanvas, jm_addNormalPortion, [50, "Stopped Main Runnable"]))]),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, fld(fld(this, f_gameStrings), f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE)]))]).

    
jmethod('JcGameMidlet', i, jm_getGameCanvasRunnableInterface, [],
    [nop,
        ret(fld(this, f_allbinaryGameCanvasRunnableInterface))]).

    
jmethod('JcGameMidlet', i, jm_setGameCanvasRunnableInterface, [l_gameCanvasRunnableInterface],
    [nop,
        set(fld(this, f_allbinaryGameCanvasRunnableInterface), l_gameCanvasRunnableInterface)]).

    
jmethod('JcGameMidlet', i, jm_createGameLayerManager, [],
    [nop,
        local(l_gameInfo, new('JcGameInfo', [fld(scall('JcGameTypeFactory', jm_getInstance, []), f_SINGLE_PLAYER), sf('JcGameMode', 'SERVER'), fld(scall('JcPlayerTypesFactory', jm_getInstance, []), f_PLAYER_TYPE_ONE), 1, 1])),
        ret(new('JcAllBinaryGameLayerManager', [fld(fld(this, f_basicColorFactory), f_BLACK), fld(fld(this, f_basicColorFactory), f_WHITE), l_gameInfo]))]).

    
jmethod('JcGameMidlet', i, jm_getGameOptionsForm, [],
    [nop,
        local(l_layerManager, send(this, jm_createGameLayerManager, [])),
        ret(send(scall('JcGameOptionsFormFactory', jm_getInstance, []), jm_init, [this, "Game Options", send(l_layerManager, jm_getBackgroundBasicColor, []), send(l_layerManager, jm_getForegroundBasicColor, [])]))]).

    
jmethod('JcGameMidlet', i, jm_save, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_SAVE)])),
        local(l_hashtable, send(this, jm_getCurrentStateHashtable, [])),
        do(send(scall('JcGamePersistanceSingleton', jm_getInstance, []), jm_save, [fld(this, f_abeClientInformation), l_hashtable]))]).

    
jmethod('JcGameMidlet', i, jm_getCurrentStateHashtable, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "getCurrentStateHashtable"])),
        local(l_hashtable, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        if(ne(fld(this, f_allbinaryGameCanvasRunnableInterface), sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE')), [
            local(l_currentHashtable, send(fld(this, f_allbinaryGameCanvasRunnableInterface), jm_getCurrentStateHashtable, [])),
            local(l_enumeration, send(l_currentHashtable, jm_keys, [])),
            local(l_key, null),
            while(send(fld(this, f_enumerationUtil), jm_hasMoreElements, [l_enumeration]), [
                set(l_key, send(fld(this, f_enumerationUtil), jm_nextElement, [l_enumeration])),
                do(send(l_hashtable, jm_put, [l_key, send(l_currentHashtable, jm_get, [l_key])]))])], []),
        ret(l_hashtable)]).

    
jmethod('JcGameMidlet', i, jm_setLoadGameForm, [l_loadGameForm],
    [nop,
        set(fld(this, f_loadGameForm), l_loadGameForm)]).

    
jmethod('JcGameMidlet', i, jm_getLoadGameForm, [],
    [nop,
        ret(fld(this, f_loadGameForm))]).

    
jmethod('JcGameMidlet', i, jm_setResized, [l_resized],
    [nop,
        set(fld(this, f_resized_GameMidlet), l_resized)]).

    
jmethod('JcGameMidlet', i, jm_isResized, [],
    [nop,
        ret(fld(this, f_resized_GameMidlet))]).

    
jmethod('JcGameMidlet', i, jm_isDemoLoading, [],
    [nop,
        if(fld(this, f_startedBefore), [
            ret(false)], []),
        local(l_displayable, send(send(this, jm_getDisplay, []), jm_getCurrent, [])),
        if(inst(l_displayable, 'JcDemoCanvas'), [
            local(l_demoCanvas, l_displayable),
            if(send(l_demoCanvas, jm_isDemoLoading, []), [
                ret(true)], [])], []),
        ret(false)]).

