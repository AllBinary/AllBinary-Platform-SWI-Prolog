% Generated Code Do Not Modify

jclass('JcNullGameCanvasRunnable', 'JObject', ['JcGameCanvasRunnableInterface'], [f_gameStateFactory = null], ['NULL_GAME_CANVAS_RUNNABLE' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcNullGameCanvasRunnable', s, jclinit, [],
    [nop,
        set(sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'), new('JcNullGameCanvasRunnable', []))]).

jmethod('JcNullGameCanvasRunnable', s, jnew, [],
    [ret(alloc('JcNullGameCanvasRunnable', jinit_JcNullGameCanvasRunnable, [], false))]).

jmethod('JcNullGameCanvasRunnable', i, jinit_JcNullGameCanvasRunnable, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, []))]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_getTitle, [],
    [nop,
        ret(fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING))]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_isInitialized, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_isPaused, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_unPause, [],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_pause, [],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_isHighScoreSubmitted, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_setHighScoreSubmitted, [l_highScoreSubmitted],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_processGameOver, [],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_isGameOver, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_initCommands, [l_cmdListener],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_getCurrentStateHashtable, [],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_getLoadStateHashtable, [],
    [nop,
        ret(fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE))]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_setLoadStateHashtable, [l_hashtable],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_getType, [],
    [nop,
        ret(neg(i, 1))]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_setGameState, [l_gameState],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_getGameState, [],
    [nop,
        ret(fld(fld(this, f_gameStateFactory), f_NO_GAME_STATE))]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_itemStateChanged, [l_item],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_paint, [l_graphics],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_paintThreed, [l_graphics],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_isRunning, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_setRunning, [l_isRunning],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_setThread, [l_thread],
    [nop]).

    
jmethod('JcNullGameCanvasRunnable', i, jm_run, [],
    [nop]).

