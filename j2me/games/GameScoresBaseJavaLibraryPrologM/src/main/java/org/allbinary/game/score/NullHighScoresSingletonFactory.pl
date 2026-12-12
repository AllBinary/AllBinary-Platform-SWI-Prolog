% Generated Code Do Not Modify

jclass('JcNullHighScoresSingletonFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.game.score', class).

jmethod('JcNullHighScoresSingletonFactory', s, jclinit, [],
    [nop,
        set(sf('JcNullHighScoresSingletonFactory', 'SINGLETON'), new('JcHighScores', [fld(scall('JcCommonStrings', jm_getInstance, []), f_LOADING), "High Scores Not Loaded", fld(scall('JcCommonStrings', jm_getInstance, []), f_PERIODS)]))]).

jmethod('JcNullHighScoresSingletonFactory', s, jnew, [],
    [ret(alloc('JcNullHighScoresSingletonFactory', jinit_JcNullHighScoresSingletonFactory, [], false))]).

jmethod('JcNullHighScoresSingletonFactory', i, jinit_JcNullHighScoresSingletonFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcNullHighScoresSingletonFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullHighScoresSingletonFactory', 'SINGLETON'))]).

