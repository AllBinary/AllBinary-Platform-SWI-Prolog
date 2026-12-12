% Generated Code Do Not Modify

jclass('JcBaseGameBehavior', 'JcDemoGameBehavior', [], [], ['instanceC' = null], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcBaseGameBehavior', s, jclinit, [],
    [nop,
        do(scall('JcDemoGameBehavior', jclinit, [])),
        set(sf('JcBaseGameBehavior', 'instanceC'), new('JcBaseGameBehavior', []))]).

jmethod('JcBaseGameBehavior', s, jnew, [],
    [ret(alloc('JcBaseGameBehavior', jinit_JcBaseGameBehavior, [], false))]).

jmethod('JcBaseGameBehavior', i, jinit_JcBaseGameBehavior, [],
    [do(nv(this, 'JcDemoGameBehavior', jinit_JcDemoGameBehavior, []))]).

    
jmethod('JcBaseGameBehavior', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBaseGameBehavior', 'instanceC'))]).

    
jmethod('JcBaseGameBehavior', i, jm_init, [],
    [nop,
        local(l_gameAdState, send(scall('JcGameAdStateFactory', jm_getInstance, []), jm_getCurrentInstance, [])),
        do(send(l_gameAdState, jm_playingAdState, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_pause, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_pause, [l_allBinaryGameCanvas]))], []),
        local(l_features, scall('JcFeatures', jm_getInstance, [])),
        if(send(l_features, jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AS_GAME_THREAD)]), [
            local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
            do(send(l_currentDisplayableFactory, jm_setRunnable, [fld(l_allBinaryGameCanvas, f_gamePauseRunnable)]))], [])]).

    
jmethod('JcBaseGameBehavior', i, jm_unPause, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_unPause, [l_allBinaryGameCanvas]))], []),
        if(send(scall('JcFeatures', jm_getInstance, []), jm_isDefault, [fld(scall('JcOpenGLFeatureFactory', jm_getInstance, []), f_OPENGL_AS_GAME_THREAD)]), [
            local(l_currentDisplayableFactory, scall('JcCurrentDisplayableFactory', jm_getInstance, [])),
            do(send(l_currentDisplayableFactory, jm_setRunnable, [fld(l_allBinaryGameCanvas, f_gameRunnable)])),
            do(send(l_currentDisplayableFactory, jm_setDisplayable, [l_allBinaryGameCanvas]))], [])]).

    
jmethod('JcBaseGameBehavior', i, jm_updateTouch, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_updateTouch, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_updateTouch2, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_updateScreenButtonPaintable, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_updateScreenButtonPaintable, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_updateScreenButtonPaintable2, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_setGameState, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_setGameState, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_updateGameState, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_removeAllGameKeyInputListeners, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_removeAllGameKeyInputListeners, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_removeAllGameKeyInputListeners2, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_updateEndGameProcessor, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_updateEndGameProcessor, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_updateEndGameProcessor2, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_buildGame, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_buildGame, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_buildGame2, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_run, [l_allBinaryGameCanvas],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_run, [l_allBinaryGameCanvas]))], []),
        do(send(l_allBinaryGameCanvas, jm_run2, []))]).

    
jmethod('JcBaseGameBehavior', i, jm_setHighScore, [l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast],
    [nop,
        if(any([and(ne(l_allBinaryGameCanvas, null), not(inst(l_allBinaryGameCanvas, 'JcAllBinaryGameCanvas')))]), [ret(sup(this, 'JcDemoGameBehavior', jm_setHighScore, [l_abeClientInformation, l_allBinaryGameCanvas, l_name, l_score, l_autoSubmit, l_isLast]))], []),
        do(send(l_allBinaryGameCanvas, jm_setHighScore2, [l_abeClientInformation, l_name, l_score, l_autoSubmit, l_isLast]))]).

