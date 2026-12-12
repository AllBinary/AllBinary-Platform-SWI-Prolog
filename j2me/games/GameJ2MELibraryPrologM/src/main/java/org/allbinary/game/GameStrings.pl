% Generated Code Do Not Modify

jclass('JcGameStrings', 'JObject', [], [f_PROCESS_TICK = null, f_ON_GAME_INITIALIZED = null, f_UPDATESURFACE = null, f_ON_SET_DISPLAYABLE = null, f_UNPAUSE = null, f_TOGGLE_MENU = null, f_SET_GAME_OVER = null, f_GAME_STATE = null, f_SET_GAME_STATE = null, f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE = null], ['instance' = null], 'org.allbinary.game', class).

jmethod('JcGameStrings', s, jclinit, [],
    [nop,
        set(sf('JcGameStrings', 'instance'), new('JcGameStrings', []))]).

jmethod('JcGameStrings', s, jnew, [],
    [ret(alloc('JcGameStrings', jinit_JcGameStrings, [], false))]).

jmethod('JcGameStrings', i, jinit_JcGameStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_PROCESS_TICK), "processTick"),
        set(fld(this, f_ON_GAME_INITIALIZED), "onGameInitialized"),
        set(fld(this, f_UPDATESURFACE), "updateSurface"),
        set(fld(this, f_ON_SET_DISPLAYABLE), "onSetDisplayable"),
        set(fld(this, f_UNPAUSE), "unPause"),
        set(fld(this, f_TOGGLE_MENU), "toggleMenu"),
        set(fld(this, f_SET_GAME_OVER), "setGameOver"),
        set(fld(this, f_GAME_STATE), "Game State: "),
        set(fld(this, f_SET_GAME_STATE), "setGameState"),
        set(fld(this, f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE), "stopGameCanvasRunnableInterface")]).

    
jmethod('JcGameStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameStrings', 'instance'))]).

