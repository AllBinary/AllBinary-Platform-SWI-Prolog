% Generated Code Do Not Modify

jclass('JcDemoGameBehavior', 'JObject', [], [f_logUtil = null], ['instance' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcDemoGameBehavior', s, jclinit, [],
    [nop,
        set(sf('JcDemoGameBehavior', 'instance'), new('JcDemoGameBehavior', []))]).

jmethod('JcDemoGameBehavior', s, jnew, [],
    [ret(alloc('JcDemoGameBehavior', jinit_JcDemoGameBehavior, [], false))]).

jmethod('JcDemoGameBehavior', i, jinit_JcDemoGameBehavior, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, []))]).

    
jmethod('JcDemoGameBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDemoGameBehavior', 'instance'))]).

    
jmethod('JcDemoGameBehavior', i, jm_init, [],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_pause, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_unPause, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_updateTouch, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_updateScreenButtonPaintable, [l_allBinaryGameCanvas],
    [nop,
        do(send(l_allBinaryGameCanvas, jm_setTouchPaintableP, [scall('JcNullPaintable', jm_getInstance, [])]))]).

    
jmethod('JcDemoGameBehavior', i, jm_setGameState, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_removeAllGameKeyInputListeners, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_updateEndGameProcessor, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_buildGame, [l_allBinaryGameCanvas],
    [nop]).

    
jmethod('JcDemoGameBehavior', i, jm_run, [l_allBinaryGameCanvas],
    [nop,
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(send(fld(this, f_logUtil), jm_putF, [send(fld(scall('JcGameTypeFactory', jm_getInstance, []), f_BOT), jm_toString, []), this, fld(l_commonStrings, f_RUN)]))]).

    
jmethod('JcDemoGameBehavior', i, jm_setHighScore, [l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast],
    [nop]).

