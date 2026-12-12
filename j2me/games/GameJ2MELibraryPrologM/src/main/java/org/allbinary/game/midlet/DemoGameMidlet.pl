% Generated Code Do Not Modify

jclass('JcDemoGameMidlet', 'JcGameMidlet', [], [], [], 'org.allbinary.game.midlet', class).

jmethod('JcDemoGameMidlet', s, jclinit, [],
    [nop,
        do(scall('JcGameMidlet', jclinit, []))]).

    
jmethod('JcDemoGameMidlet', s, jnew, [l_clientInformationFactory],
    [ret(alloc('JcDemoGameMidlet', jinit_JcDemoGameMidlet, [l_clientInformationFactory], false))]).

jmethod('JcDemoGameMidlet', i, jinit_JcDemoGameMidlet, [l_clientInformationFactory],
    [nop,
        do(nv(this, 'JcGameMidlet', jinit_JcGameMidlet, [l_clientInformationFactory]))]).

    
jmethod('JcDemoGameMidlet', i, jm_isContinue, [],
    [nop,
        local(l_hashtable, send(this, jm_getStartStateHashtable, [])),
        if(and(ne(l_hashtable, null), cmp(gt, send(l_hashtable, jm_size, []), 0)), [
            ret(true)], [
            ret(false)])]).

    
jmethod('JcDemoGameMidlet', i, jm_getHighestLevel, [],
    [nop,
        ret(1)]).

    
jmethod('JcDemoGameMidlet', i, jm_createDemoGameCanvasRunnableInterface, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED), this, fld(fld(this, f_commonStrings), f_CREATE)])),
        ret(sf('JcNullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'))]).

    
jmethod('JcDemoGameMidlet', i, jm_createGameCanvasRunnable, [l_allBinaryGameLayerManager],
    [nop,
        throw(new('JcException', [fld(fld(this, f_commonStrings), f_NOT_IMPLEMENTED)]))]).

    
jmethod('JcDemoGameMidlet', i, jm_createGameCanvasRunnableInterface, [],
    [nop,
        ret(send(this, jm_createGameCanvasRunnable, [send(this, jm_createGameLayerManager, [])]))]).

    
jmethod('JcDemoGameMidlet', i, jm_demoSetup, [],
    [nop]).

    
jmethod('JcDemoGameMidlet', i, jm_postDemoSetup, [],
    [nop]).

    
jmethod('JcDemoGameMidlet', i, jm_setDemo, [],
    [nop,
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "setDemo"])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_start, [])),
        do(send(scall('JcPrimaryThreadPool', jm_getInstance, []), jm_runTask, [new('JcDemoRunnable', [this])]))]).

    
jmethod('JcDemoGameMidlet', i, jm_createGame, [],
    [nop,
        local(l_CREATE_GAME, "createGame"),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, l_CREATE_GAME])),
        local(l_progressCanvas, scall('JcProgressCanvasFactory', jm_getInstance, [])),
        do(send(l_progressCanvas, jm_start, [])),
        local(l_hashtable, send(this, jm_getStartStateHashtable, [])),
        do(send(this, jm_setStartStateHashtable, [fld(scall('JcStdUtil', jm_getInstance, []), f_NULL_TABLE)])),
        do(send(scall('JcPrimaryThreadPool', jm_getInstance, []), jm_runTask, [new('JcCreateGameRunnable', [this, l_hashtable])])),
        do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_END), this, l_CREATE_GAME]))]).

    
jmethod('JcDemoGameMidlet', i, jm_isReady, [],
    [nop,
        ret(true)]).

