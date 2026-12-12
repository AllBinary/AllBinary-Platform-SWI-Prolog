% Generated Code Do Not Modify

jclass('JcGameInfoData', 'JObject', [], [f_GAME_TYPE = null, f_GAME_MODE = null, f_PLAYER_TYPE = null, f_HIGHEST_LEVEL = null, f_CURRENT_LEVEL = null, f_SOFTWARE_INFORMATION = null], ['instance' = null], 'org.allbinary.game', class).

jmethod('JcGameInfoData', s, jclinit, [],
    [nop,
        set(sf('JcGameInfoData', 'instance'), new('JcGameInfoData', []))]).

    
jmethod('JcGameInfoData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcGameInfoData', 'instance'))]).

    
jmethod('JcGameInfoData', s, jnew, [],
    [ret(alloc('JcGameInfoData', jinit_JcGameInfoData, [], false))]).

jmethod('JcGameInfoData', i, jinit_JcGameInfoData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_GAME_TYPE), "GAME_TYPE"),
        set(fld(this, f_GAME_MODE), "GAME_MODE"),
        set(fld(this, f_PLAYER_TYPE), "PLAYER_TYPE"),
        set(fld(this, f_HIGHEST_LEVEL), "HIGHEST_LEVEL"),
        set(fld(this, f_CURRENT_LEVEL), "CURRENT_LEVEL"),
        set(fld(this, f_SOFTWARE_INFORMATION), "SOFTWARE_INFORMATION")]).

