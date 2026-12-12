% Generated Code Do Not Modify

jclass('JcIntermissionFactory', 'JObject', [], [f_START_LEVEL_INTERMISSION_GAME_STATE = null, f_WAIT_LEVEL_INTERMISSION_GAME_STATE = null, f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = null, f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = null], ['instance' = null], 'org.allbinary.game', class).

jmethod('JcIntermissionFactory', s, jclinit, [],
    [nop,
        set(sf('JcIntermissionFactory', 'instance'), new('JcIntermissionFactory', []))]).

jmethod('JcIntermissionFactory', s, jnew, [],
    [ret(alloc('JcIntermissionFactory', jinit_JcIntermissionFactory, [], false))]).

jmethod('JcIntermissionFactory', i, jinit_JcIntermissionFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_START_LEVEL_INTERMISSION_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["START_LEVEL_INTERMISSION_GAME_STATE"])),
        set(fld(this, f_WAIT_LEVEL_INTERMISSION_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["WAIT_LEVEL_INTERMISSION_GAME_STATE"])),
        set(fld(this, f_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE"])),
        set(fld(this, f_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE"]))]).

    
jmethod('JcIntermissionFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcIntermissionFactory', 'instance'))]).

