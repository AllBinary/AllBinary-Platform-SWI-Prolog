% Generated Code Do Not Modify

jclass('JcRaceGameStateFactory', 'JObject', [], [f_START_GAME_STATE = null, f_YELLOW_LIGHT_GAME_STATE = null, f_RED_LIGHT_GAME_STATE = null], ['instance' = null], 'org.allbinary.game.state', class).

jmethod('JcRaceGameStateFactory', s, jclinit, [],
    [nop,
        set(sf('JcRaceGameStateFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT))]).

jmethod('JcRaceGameStateFactory', s, jnew, [],
    [ret(alloc('JcRaceGameStateFactory', jinit_JcRaceGameStateFactory, [], false))]).

jmethod('JcRaceGameStateFactory', i, jinit_JcRaceGameStateFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_START_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["START_GAME_STATE"])),
        set(fld(this, f_YELLOW_LIGHT_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["YELLOW_LIGHT_GAME_STATE"])),
        set(fld(this, f_RED_LIGHT_GAME_STATE), send(scall('JcGameStateFactory', jm_getInstance, []), jm_createGameState, ["RED_LIGHT_GAME_STATE"]))]).

    
jmethod('JcRaceGameStateFactory', s, jm_getInstance, [],
    [nop,
        if(eq(sf('JcRaceGameStateFactory', 'instance'), fld(scall('JcNullUtil', jm_getInstance, []), f_NULL_OBJECT)), [
            set(sf('JcRaceGameStateFactory', 'instance'), new('JcRaceGameStateFactory', []))], []),
        ret(sf('JcRaceGameStateFactory', 'instance'))]).

