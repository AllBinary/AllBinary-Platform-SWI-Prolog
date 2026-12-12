% Generated Code Do Not Modify

jclass('JcBasicHighScoresGameInfoFactory', 'JObject', [], [f_MULTI_PLAYER_SERVER = null, f_SINGLE_PLAYER_SERVER = null], ['SINGLETON' = null], 'org.allbinary.game', class).

jmethod('JcBasicHighScoresGameInfoFactory', s, jclinit, [],
    [nop,
        set(sf('JcBasicHighScoresGameInfoFactory', 'SINGLETON'), new('JcBasicHighScoresGameInfoFactory', []))]).

jmethod('JcBasicHighScoresGameInfoFactory', s, jnew, [],
    [ret(alloc('JcBasicHighScoresGameInfoFactory', jinit_JcBasicHighScoresGameInfoFactory, [], false))]).

jmethod('JcBasicHighScoresGameInfoFactory', i, jinit_JcBasicHighScoresGameInfoFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_MULTI_PLAYER_SERVER), new('JcGameInfo', [fld(scall('JcGameTypeFactory', jm_getInstance, []), f_MULTI_PLAYER), sf('JcGameMode', 'SERVER'), fld(scall('JcPlayerTypesFactory', jm_getInstance, []), f_PLAYER_TYPE_ONE), 0, 0])),
        set(fld(this, f_SINGLE_PLAYER_SERVER), new('JcGameInfo', [fld(scall('JcGameTypeFactory', jm_getInstance, []), f_SINGLE_PLAYER), sf('JcGameMode', 'SERVER'), fld(scall('JcPlayerTypesFactory', jm_getInstance, []), f_PLAYER_TYPE_ONE), 0, 0]))]).

    
jmethod('JcBasicHighScoresGameInfoFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBasicHighScoresGameInfoFactory', 'SINGLETON'))]).

