% Generated Code Do Not Modify

jclass('JcRemoteErrorHighScoresSingletonFactory', 'JObject', [], [], ['SINGLETON' = null], 'org.allbinary.game.score', class).

jmethod('JcRemoteErrorHighScoresSingletonFactory', s, jclinit, [],
    [nop,
        set(sf('JcRemoteErrorHighScoresSingletonFactory', 'SINGLETON'), new('JcHighScores', [fld(scall('JcCommonStrings', jm_getInstance, []), f_LOADING), "Remote High Scores Did Not Load", fld(scall('JcCommonStrings', jm_getInstance, []), f_PERIODS)]))]).

jmethod('JcRemoteErrorHighScoresSingletonFactory', s, jnew, [],
    [ret(alloc('JcRemoteErrorHighScoresSingletonFactory', jinit_JcRemoteErrorHighScoresSingletonFactory, [], false))]).

jmethod('JcRemoteErrorHighScoresSingletonFactory', i, jinit_JcRemoteErrorHighScoresSingletonFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcRemoteErrorHighScoresSingletonFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcRemoteErrorHighScoresSingletonFactory', 'SINGLETON'))]).

