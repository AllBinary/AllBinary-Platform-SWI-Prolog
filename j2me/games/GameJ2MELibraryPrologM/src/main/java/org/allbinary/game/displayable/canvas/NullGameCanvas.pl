% Generated Code Do Not Modify

jclass('JcNullGameCanvas', 'JcAllBinaryGameCanvas', [], [f_runningNull = false], ['instance' = null, 'NO_GAME' = null, 'TYPE' = 0], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcNullGameCanvas', s, jclinit, [],
    [nop,
        do(scall('JcAllBinaryGameCanvas', jclinit, [])),
        set(sf('JcNullGameCanvas', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)),
        set(sf('JcNullGameCanvas', 'NO_GAME'), "No Background Game"),
        set(sf('JcNullGameCanvas', 'TYPE'), 1)]).

    
jmethod('JcNullGameCanvas', s, jm_createNull, [],
    [nop,
        try([
            ret(new('JcNullGameCanvas', [scall('JcAllBinaryGameLayerManager', jm_getNullInstance, [])]))], [c(['JcException'], l_e, [
            do(send(scall('JcLogUtil', jm_getInstance, []), jm_put, [fld(scall('JcCommonStrings', jm_getInstance, []), f_EXCEPTION), "NullGameCanvas", fld(scall('JcCommonStrings', jm_getInstance, []), f_GET_INSTANCE), l_e])),
            throw(new('JcRuntimeException', []))])], none)]).

    
jmethod('JcNullGameCanvas', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcNullGameCanvas', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcNullGameCanvas', 'instance'), scall('JcNullGameCanvas', jm_createNull, []))], []),
        ret(sf('JcNullGameCanvas', 'instance'))]).

    
jmethod('JcNullGameCanvas', s, jm_createCanvas, [l_gameLayerManager],
    [nop,
        local(l_nullGameCanvas, new('JcNullGameCanvas', [l_gameLayerManager])),
        do(send(l_nullGameCanvas, jm_setInitialized, [true])),
        do(send(l_nullGameCanvas, jm_setTitle, [sf('JcNullGameCanvas', 'NO_GAME')])),
        ret(l_nullGameCanvas)]).

    
jmethod('JcNullGameCanvas', s, jnew, [l_gameLayerManager],
    [ret(alloc('JcNullGameCanvas', jinit_JcNullGameCanvas, [l_gameLayerManager], false))]).

jmethod('JcNullGameCanvas', i, jinit_JcNullGameCanvas, [l_gameLayerManager],
    [nop,
        do(nv(this, 'JcAllBinaryGameCanvas', jinit_JcAllBinaryGameCanvas, [sf('JcNullCommandListener', 'NULL_COMMAND_LISTENER'), l_gameLayerManager, scall('JcNoHighScoresFactory', jm_getInstance, []), sf('JcBasicBuildGameInitializerFactory', 'NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY'), false])),
        set(fld(this, f_runningNull), true),
        do(sup(this, 'JcAllBinaryGameCanvas', jm_setWait, [1200]))]).

    
jmethod('JcNullGameCanvas', i, jm_isGameOver, [],
    [nop,
        ret(false)]).

    
jmethod('JcNullGameCanvas', i, jm_setRunning, [l_running],
    [nop,
        set(fld(this, f_runningNull), l_running)]).

    
jmethod('JcNullGameCanvas', i, jm_isRunning, [],
    [nop,
        ret(fld(this, f_runningNull))]).

    
jmethod('JcNullGameCanvas', i, jm_pause, [],
    [nop,
        do(send(this, jm_setPaused, [true]))]).

    
jmethod('JcNullGameCanvas', i, jm_unPause, [],
    [nop,
        do(send(this, jm_setPaused, [false]))]).

    
jmethod('JcNullGameCanvas', i, jm_initCommands, [l_cmdListener],
    [nop,
        do(send(this, jm_removeAllCommands, [])),
        do(send(this, jm_setCommandListener, [l_cmdListener]))]).

    
jmethod('JcNullGameCanvas', i, jm_buildGameInit, [l_isProgress],
    [nop]).

    
jmethod('JcNullGameCanvas', i, jm_draw, [l_graphics],
    [nop,
        if(any([and(ne(l_graphics, null), not(inst(l_graphics, 'JcGraphics')))]), [ret(sup(this, 'JcAllBinaryGameCanvas', jm_draw, [l_graphics]))], [])]).

    
jmethod('JcNullGameCanvas', i, jm_run, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END_RUNNABLE), this, fld(fld(this, f_commonStrings), f_RUN)]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, fld(fld(this, f_commonStrings), f_RUN), l_e]))])], none)]).

    
jmethod('JcNullGameCanvas', i, jm_getType, [],
    [nop,
        ret(sf('JcNullGameCanvas', 'TYPE'))]).

