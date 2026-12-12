% Generated Code Do Not Modify

jclass('JcEndGameProcessor', 'JcProcessor', [], [f_gameStateFactory = null, f_gameCanvas = null, f_WAIT = 0], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcEndGameProcessor', s, jclinit, [],
    [nop,
        do(scall('JcProcessor', jclinit, []))]).

    
jmethod('JcEndGameProcessor', s, jnew, [l_gameCanvas],
    [ret(alloc('JcEndGameProcessor', jinit_JcEndGameProcessor, [l_gameCanvas], false))]).

jmethod('JcEndGameProcessor', i, jinit_JcEndGameProcessor, [l_gameCanvas],
    [nop,
        do(nv(this, 'JcProcessor', jinit_JcProcessor, [])),
        set(fld(this, f_gameStateFactory), scall('JcGameStateFactory', jm_getInstance, [])),
        set(fld(this, f_WAIT), 5000),
        set(fld(this, f_gameCanvas), l_gameCanvas)]).

    
jmethod('JcEndGameProcessor', i, jm_process, [],
    [nop,
        if(send(fld(this, f_gameCanvas), jm_isHighScoreSubmitted, []), [
            if(send(send(fld(this, f_gameCanvas), jm_getGameStateTimeHelper, []), jm_isElapsedTNT, [fld(this, f_WAIT)]), [
                if(eq(send(fld(this, f_gameCanvas), jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_SHOW_END_RESULT_GAME_STATE)), [
                    local(l_highScoresBase, fld(fld(this, f_gameCanvas), f_highScoresHelper)),
                    local(l_highScores, send(l_highScoresBase, jm_getSelectedHighScores, [])),
                    if(ne(l_highScores, scall('JcNullHighScoresSingletonFactory', jm_getInstance, [])), [
                        do(send(l_highScoresBase, jm_selectHighScores, [])),
                        do(send(send(fld(this, f_gameCanvas), jm_getRealHighScoresPaintable, []), jm_setHighScores, [l_highScores])),
                        do(send(fld(this, f_gameCanvas), jm_setGameState, [fld(fld(this, f_gameStateFactory), f_SHOW_HIGH_SCORE_GAME_STATE)])),
                        do(send(fld(this, f_gameCanvas), jm_setHighScoresPaintable, [send(fld(this, f_gameCanvas), jm_getRealHighScoresPaintable, [])]))], [])], [
                    if(eq(send(fld(this, f_gameCanvas), jm_getGameState, []), fld(fld(this, f_gameStateFactory), f_SHOW_HIGH_SCORE_GAME_STATE)), [
                    do(send(fld(this, f_gameCanvas), jm_setGameState, [fld(fld(this, f_gameStateFactory), f_SHOW_END_RESULT_GAME_STATE)])),
                    do(send(fld(this, f_gameCanvas), jm_setHighScoresPaintable, [scall('JcNullPaintable', jm_getInstance, [])]))], [])])], [])], [])]).

