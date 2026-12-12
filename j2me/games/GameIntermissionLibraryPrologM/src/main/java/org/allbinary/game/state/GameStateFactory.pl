% Generated Code Do Not Modify

jclass('JcGameStateFactory', 'JObject', [], [f_index = 0, f_NO_GAME_STATE = null, f_PLAYING_GAME_STATE = null, f_SHOW_END_RESULT_GAME_STATE = null, f_SHOW_HIGH_SCORE_GAME_STATE = null], ['instance' = null], 'org.allbinary.game.state', class).

jmethod('JcGameStateFactory', s, jclinit, [],
    [nop,
        set(sf('JcGameStateFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

    
jmethod('JcGameStateFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcGameStateFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcGameStateFactory', 'instance'), new('JcGameStateFactory', []))], []),
        ret(sf('JcGameStateFactory', 'instance'))]).

    
jmethod('JcGameStateFactory', s, jnew, [],
    [ret(alloc('JcGameStateFactory', jinit_JcGameStateFactory, [], false))]).

jmethod('JcGameStateFactory', i, jinit_JcGameStateFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_index), 0),
        set(fld(this, f_NO_GAME_STATE), send(this, jm_createGameState, ["NO_GAME_STATE"])),
        set(fld(this, f_PLAYING_GAME_STATE), send(this, jm_createGameState, ["PLAYING_GAME_STATE"])),
        set(fld(this, f_SHOW_END_RESULT_GAME_STATE), send(this, jm_createGameState, ["SHOW_END_RESULT_GAME_STATE"])),
        set(fld(this, f_SHOW_HIGH_SCORE_GAME_STATE), send(this, jm_createGameState, ["SHOW_HIGH_SCORE_GAME_STATE"]))]).

    
jmethod('JcGameStateFactory', i, jm_createGameState, [l_name],
    [nop,
        ret(new('JcGameState', [l_name, post(fld(this, f_index), i, 1)]))]).

