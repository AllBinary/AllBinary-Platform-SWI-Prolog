% Generated Code Do Not Modify

jclass('JcHighScoresCanvas', 'JcGameCommandCanvas', ['JcHighScoresResultsListener'], [f_paintable = null, f_highScoreCommandsFactory = null, f_waitPaintable = null, f_highScoresPaintable = null, f_highScoresFactoryInterface = null, f_colorFillPaintable = null, f_highScoresHelper = null, f_gameInfo = null, f_highScoresCanvasInputProcessor = null, f_currentCommand = null, f_hasPainted = false], ['NAME' = null], 'org.allbinary.game.score.displayable', class).

jmethod('JcHighScoresCanvas', s, jclinit, [],
    [nop,
        do(scall('JcGameCommandCanvas', jclinit, [])),
        set(sf('JcHighScoresCanvas', 'NAME'), "HighScoresCanvas")]).

    
jmethod('JcHighScoresCanvas', s, jnew, [l_commandListener, l_allBinaryGameLayerManager, l_gameInfo, l_paintable, l_highScoresFactoryInterface, l_highScoresCanvasInputProcessorFactoryInterface],
    [ret(alloc('JcHighScoresCanvas', jinit_JcHighScoresCanvas, [l_commandListener, l_allBinaryGameLayerManager, l_gameInfo, l_paintable, l_highScoresFactoryInterface, l_highScoresCanvasInputProcessorFactoryInterface], false))]).

jmethod('JcHighScoresCanvas', i, jinit_JcHighScoresCanvas, [l_commandListener, l_allBinaryGameLayerManager, l_gameInfo, l_paintable, l_highScoresFactoryInterface, l_highScoresCanvasInputProcessorFactoryInterface],
    [nop,
        do(nv(this, 'JcGameCommandCanvas', jinit_JcGameCommandCanvas, [l_commandListener, sf('JcHighScoresCanvas', 'NAME'), send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), send(l_allBinaryGameLayerManager, jm_getForegroundBasicColor, [])])),
        set(fld(this, f_paintable), scall('JcNullPaintable', jm_getInstance, [])),
        set(fld(this, f_highScoreCommandsFactory), scall('JcHighScoreCommandsFactory', jm_getInstance, [])),
        set(fld(this, f_waitPaintable), new('JcSimpleTextPaintable', [fld(fld(this, f_commonStrings), f_PLEASE_WAIT_FOR_SERVER), fld(scall('JcBasicColorFactory', jm_getInstance, []), f_WHITE)])),
        set(fld(this, f_highScoresHelper), new('JcHighScoresHelperBase', [])),
        set(fld(this, f_currentCommand), idx(fld(fld(this, f_highScoreCommandsFactory), f_HIGH_SCORE_COMMANDS), 0)),
        set(fld(this, f_hasPainted), false),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
        set(fld(this, f_highScoresPaintable), l_paintable),
        set(fld(this, f_highScoresFactoryInterface), l_highScoresFactoryInterface),
        set(fld(this, f_highScoresCanvasInputProcessor), send(l_highScoresCanvasInputProcessorFactoryInterface, jm_getInstance, [this])),
        set(fld(this, f_gameInfo), l_gameInfo),
        do(send(fld(this, f_waitPaintable), jm_setBasicColorP, [send(l_allBinaryGameLayerManager, jm_getForegroundBasicColor, [])])),
        do(send(send(this, jm_getHighScoresPaintable, []), jm_setBasicColorP, [send(l_allBinaryGameLayerManager, jm_getForegroundBasicColor, [])])),
        set(fld(this, f_colorFillPaintable), send(scall('JcColorFillPaintableFactory', jm_getInstance, []), jm_getInstance, [send(l_allBinaryGameLayerManager, jm_getBackgroundBasicColor, []), false])),
        if(eq(alen(send(fld(this, f_highScoresHelper), jm_getHighScoresArray, [])), alen(fld(scall('JcNoHighScoresFactory', jm_getInstance, []), f_NO_HIGH_SCORES))), [
            do(send(this, jm_setPaintable, [fld(this, f_waitPaintable)]))], [
            do(send(fld(this, f_logUtil), jm_putF, ["Show HighScores that are already loaded", this, fld(fld(this, f_commonStrings), f_CONSTRUCTOR)])),
            do(send(this, jm_updateCommand, [fld(this, f_currentCommand)])),
            do(send(this, jm_setPaintable, [send(this, jm_getHighScoresPaintable, [])]))]),
        do(send(scall('JcSecondaryThreadPool', jm_getInstance, []), jm_runTask, [new('JcHighScoreRunnable', [this])]))]).

    
jmethod('JcHighScoresCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_addCommand, [fld(scall('JcGameCommandsFactory', jm_getInstance, []), f_CLOSE_AND_SHOW_GAME_CANVAS)])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcHighScoresCanvas', i, jm_open, [],
    [nop,
        do(sup(this, 'JcGameCommandCanvas', jm_open, [])),
        do(send(fld(this, f_highScoresCanvasInputProcessor), jm_open, []))]).

    
jmethod('JcHighScoresCanvas', i, jm_close, [],
    [nop,
        do(sup(this, 'JcGameCommandCanvas', jm_close, [])),
        do(send(fld(this, f_highScoresCanvasInputProcessor), jm_close, []))]).

    
jmethod('JcHighScoresCanvas', i, jm_paint, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics]))], []),
        do(send(fld(this, f_colorFillPaintable), jm_paint, [l_graphics])),
        do(send(fld(this, f_paintable), jm_paint, [l_graphics])),
        if(ne(fld(this, f_waitPaintable), fld(this, f_paintable)), [
            do(send(fld(this, f_highScoresCanvasInputProcessor), jm_paint, [l_graphics]))], []),
        do(sup(this, 'JcGameCommandCanvas', jm_paint, [l_graphics])),
        set(fld(this, f_hasPainted), true)]).

    
jmethod('JcHighScoresCanvas', i, jm_executeUpdate, [],
    [nop,
        try([
            do(send(fld(this, f_highScoresFactoryInterface), jm_fetchHighScores, [send(this, jm_getGameInfo, []), this]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_UPDATE), l_e]))])], none)]).

    
jmethod('JcHighScoresCanvas', i, jm_getHighScoresPaintable, [],
    [nop,
        ret(fld(this, f_highScoresPaintable))]).

    
jmethod('JcHighScoresCanvas', i, jm_setHighScoresArray, [l_highScoresArray],
    [nop,
        try([
            if(ne(l_highScoresArray, null), [
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_appendint, [alen(l_highScoresArray)]), jm_toString, []), this, "setHighScoresArray"]))], [
                do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "setHighScoresArray"]))]),
            do(send(fld(this, f_highScoresHelper), jm_setHighScoresArray, [l_highScoresArray])),
            do(send(this, jm_updateCommand, [fld(this, f_currentCommand)])),
            do(send(this, jm_setPaintable, [send(this, jm_getHighScoresPaintable, [])]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_UPDATE), l_e]))])], none)]).

    
jmethod('JcHighScoresCanvas', i, jm_updateCommand, [l_command],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, [fld(fld(this, f_commonStrings), f_START)]), jm_append, [send(fld(this, f_stringUtil), jm_toString, [l_command])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_UPDATE)])),
        local(l_gameCommandsFactory, scall('JcGameCommandsFactory', jm_getInstance, [])),
        if(send(fld(this, f_highScoreCommandsFactory), jm_isHighScoreCommand, [l_command]), [
            local(l_index, send(fld(this, f_highScoreCommandsFactory), jm_getIndex, [l_command])),
            local(l_nextIndex, bin(i, add, l_index, 1)),
            local(l_highScoresArray, send(fld(this, f_highScoresHelper), jm_getHighScoresArray, [])),
            if(cmp(ge, l_nextIndex, alen(l_highScoresArray)), [
                set(l_nextIndex, 0)], []),
            if(cmp(gt, alen(l_highScoresArray), 0), [
                do(send(send(this, jm_getHighScoresPaintable, []), jm_setHighScores, [idx(l_highScoresArray, l_index)]))], [
                do(send(send(this, jm_getHighScoresPaintable, []), jm_setHighScores, [scall('JcNullHighScoresSingletonFactory', jm_getInstance, [])]))]),
            if(ne(l_index, l_nextIndex), [
                do(send(this, jm_removeAllCommands, [])),
                do(send(this, jm_addCommand, [fld(l_gameCommandsFactory, f_CLOSE_AND_SHOW_GAME_CANVAS)])),
                do(send(this, jm_addCommand, [idx(fld(fld(this, f_highScoreCommandsFactory), f_HIGH_SCORE_COMMANDS), l_nextIndex)]))], [])], []),
        set(fld(this, f_currentCommand), l_command),
        do(send(this, jm_close, [])),
        do(sup(this, 'JcGameCommandCanvas', jm_initMenu, [])),
        do(send(this, jm_open, [])),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

    
jmethod('JcHighScoresCanvas', i, jm_getGameInfo, [],
    [nop,
        ret(fld(this, f_gameInfo))]).

    
jmethod('JcHighScoresCanvas', i, jm_setPaintable, [l_paintable],
    [nop,
        set(fld(this, f_paintable), l_paintable),
        do(send(fld(this, f_repaintBehavior), jm_onChangeRepaint, [this]))]).

