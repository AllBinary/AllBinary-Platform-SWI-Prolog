% Generated Code Do Not Modify

jclass('JcRemoteHighScoresData', 'JObject', [], [f_HIGH_SCORES = null, f_CUSTOMER_USER_NAME = null, f_DISPLAY_NAME = null, f_SCORE = null, f_GAME_INFO = null, f_GAME_CONFIGURATION = null], ['SINGLETON' = null], 'org.allbinary.game.score.remote', class).

jmethod('JcRemoteHighScoresData', s, jclinit, [],
    [nop,
        set(sf('JcRemoteHighScoresData', 'SINGLETON'), new('JcRemoteHighScoresData', []))]).

jmethod('JcRemoteHighScoresData', s, jnew, [],
    [ret(alloc('JcRemoteHighScoresData', jinit_JcRemoteHighScoresData, [], false))]).

jmethod('JcRemoteHighScoresData', i, jinit_JcRemoteHighScoresData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_HIGH_SCORES), "HIGH_SCORES"),
        set(fld(this, f_CUSTOMER_USER_NAME), "CUSTOMER_USER_NAME"),
        set(fld(this, f_DISPLAY_NAME), "DISPLAY_NAME"),
        set(fld(this, f_SCORE), "SCORE"),
        set(fld(this, f_GAME_INFO), "GAME_INFO"),
        set(fld(this, f_GAME_CONFIGURATION), "GAME_CONFIGURATION")]).

    
jmethod('JcRemoteHighScoresData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRemoteHighScoresData', 'SINGLETON'))]).

