% Generated Code Do Not Modify

jclass('JcEndGameInfo', 'JObject', [], [f_NORMAL_GAME_OVER = null, f_NORMAL_GAME_OVER_WIN = null, f_gameOverStr = null, f_winStr = null], [], 'org.allbinary.game.displayable.canvas', class).

jmethod('JcEndGameInfo', s, jclinit, [],
    [nop]).

    
jmethod('JcEndGameInfo', s, jnew, [],
    [ret(alloc('JcEndGameInfo', jinit_JcEndGameInfo, [], false))]).

jmethod('JcEndGameInfo', i, jinit_JcEndGameInfo, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NORMAL_GAME_OVER), "Game Over"),
        set(fld(this, f_NORMAL_GAME_OVER_WIN), "You Won"),
        set(fld(this, f_gameOverStr), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)),
        set(fld(this, f_winStr), fld(this, f_gameOverStr))]).

    
jmethod('JcEndGameInfo', i, jm_update, [l_gameInfo, l_myCanvas],
    [nop,
        do(send(this, jm_setGameOverStr, [fld(this, f_NORMAL_GAME_OVER)])),
        do(send(this, jm_setWinStr, [fld(this, f_NORMAL_GAME_OVER_WIN)]))]).

    
jmethod('JcEndGameInfo', i, jm_getGameOverStr, [],
    [nop,
        ret(fld(this, f_gameOverStr))]).

    
jmethod('JcEndGameInfo', i, jm_setGameOverStr, [l_gameOverStr],
    [nop,
        set(fld(this, f_gameOverStr), l_gameOverStr)]).

    
jmethod('JcEndGameInfo', i, jm_getWinStr, [],
    [nop,
        ret(fld(this, f_winStr))]).

    
jmethod('JcEndGameInfo', i, jm_setWinStr, [l_winStr],
    [nop,
        set(fld(this, f_winStr), l_winStr)]).

